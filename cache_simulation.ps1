<#
缓存命中率模拟系统
使用函数和哈希表实现，避免类定义的语法问题
#>

function New-Cache {
    param(
        [int]$Size = 256,
        [int]$BlockSize = 4,
        [int]$Associativity = 4
    )
    
    $sets = $Size / ($BlockSize * $Associativity)
    $indexBits = [math]::Floor([math]::Log($sets, 2))
    $offsetBits = [math]::Floor([math]::Log($BlockSize, 2))
    $tagBits = 32 - $indexBits - $offsetBits
    
    # 初始化缓存
    $cache = @{}
    for ($i = 0; $i -lt $sets; $i++) {
        $cache[$i] = @()
        for ($j = 0; $j -lt $Associativity; $j++) {
            $cache[$i] += @{
                Valid = $false
                Tag = 0
                Data = 0
            }
        }
    }
    
    return @{
        Size = $Size
        BlockSize = $BlockSize
        Associativity = $Associativity
        Sets = $sets
        IndexBits = $indexBits
        OffsetBits = $offsetBits
        TagBits = $tagBits
        Cache = $cache
        HitCount = 0
        MissCount = 0
        TotalCount = 0
    }
}

function Access-Cache {
    param(
        [hashtable]$Cache,
        [int64]$Addr,
        [bool]$IsWrite = $false,
        [int32]$Data = 0
    )
    
    $Cache.TotalCount++
    
    # 计算索引、标签和偏移
    $index = ($Addr -shr $Cache.OffsetBits) -band ((1 -shl $Cache.IndexBits) - 1)
    $tag = $Addr -shr ($Cache.OffsetBits + $Cache.IndexBits)
    $offset = $Addr -band ((1 -shl $Cache.OffsetBits) - 1)
    
    # 检查缓存命中
    $hit = $false
    $readData = 0
    
    foreach ($line in $Cache.Cache[$index]) {
        if ($line.Valid -and $line.Tag -eq $tag) {
            $hit = $true
            if (-not $IsWrite) {
                $readData = $line.Data
            } else {
                $line.Data = $Data
            }
            break
        }
    }
    
    if ($hit) {
        $Cache.HitCount++
    } else {
        $Cache.MissCount++
        # 替换策略：使用LRU（简化版）
        # 找到第一个无效行或替换第一行
        $replaceIdx = -1
        for ($i = 0; $i -lt $Cache.Associativity; $i++) {
            if (-not $Cache.Cache[$index][$i].Valid) {
                $replaceIdx = $i
                break
            }
        }
        if ($replaceIdx -eq -1) {
            $replaceIdx = 0  # 如果所有行都有效，替换第一行
        }
        
        # 更新缓存行
        $Cache.Cache[$index][$replaceIdx].Valid = $true
        $Cache.Cache[$index][$replaceIdx].Tag = $tag
        $Cache.Cache[$index][$replaceIdx].Data = if ($IsWrite) { $Data } else { 0xDEADBEEF }
    }
    
    return @($hit, $readData)
}

function Get-CacheStats {
    param(
        [hashtable]$Cache
    )
    
    $hitRate = 0
    if ($Cache.TotalCount -gt 0) {
        $hitRate = ($Cache.HitCount / $Cache.TotalCount) * 100
    }
    
    return @(
        $Cache.TotalCount,
        $Cache.HitCount,
        $Cache.MissCount,
        $hitRate
    )
}

function New-MemoryAccessGenerator {
    param(
        [int]$Pattern = 0
    )
    
    return @{
        Pattern = $Pattern
        Addr = 0
        Counter = 0
    }
}

function Generate-MemoryAccess {
    param(
        [hashtable]$Generator
    )
    
    $Generator.Counter++
    
    # 25% 写操作
    $isWrite = $Generator.Counter % 8 -lt 2
    $data = $Generator.Counter
    
    if ($Generator.Pattern -eq 0) {
        # 顺序访问
        $addr = $Generator.Addr
        $Generator.Addr += 4
    } elseif ($Generator.Pattern -eq 1) {
        # 随机访问
        $addr = Get-Random -Minimum 0 -Maximum 0xFFFFFFFF
    } elseif ($Generator.Pattern -eq 2) {
        # 局部性访问
        if ($Generator.Counter % 16 -lt 12) {
            # 局部顺序访问
            $addr = $Generator.Addr
            $Generator.Addr += 4
        } else {
            # 随机跳转
            $addr = Get-Random -Minimum 0 -Maximum 0xFFFFFFFF
        }
    } else {
        $addr = $Generator.Addr
        $Generator.Addr += 4
    }
    
    return @($addr, $isWrite, $data)
}

function Simulate-CacheHitRate {
    param(
        [int]$Pattern = 0,
        [int]$AccessCount = 1000,
        [int]$CacheSize = 256,
        [int]$BlockSize = 4,
        [int]$Associativity = 4
    )
    
    Write-Host "`n=== 缓存命中率模拟 ==="
    Write-Host "缓存配置: 大小=${CacheSize}B, 块大小=${BlockSize}B, 相联度=${Associativity}"
    $patternName = switch ($Pattern) {
        0 { "顺序访问" }
        1 { "随机访问" }
        2 { "局部性访问" }
        default { "顺序访问" }
    }
    Write-Host "访问模式: $patternName"
    Write-Host "访问次数: $AccessCount"
    
    # 初始化缓存和访问生成器
    $cache = New-Cache -Size $CacheSize -BlockSize $BlockSize -Associativity $Associativity
    $generator = New-MemoryAccessGenerator -Pattern $Pattern
    
    # 模拟访问
    for ($i = 0; $i -lt $AccessCount; $i++) {
        $access = Generate-MemoryAccess -Generator $generator
        $addr = $access[0]
        $isWrite = $access[1]
        $data = $access[2]
        Access-Cache -Cache $cache -Addr $addr -IsWrite $isWrite -Data $data
        
        # 每100次访问打印一次状态
        if (($i + 1) % 100 -eq 0) {
            $stats = Get-CacheStats -Cache $cache
            $total = $stats[0]
            $hits = $stats[1]
            $misses = $stats[2]
            $rate = $stats[3]
            Write-Host "访问 $($i+1): 总访问=$total, 命中=$hits, 未命中=$misses, 命中率=$($rate.ToString('0.00'))%"
        }
    }
    
    # 打印最终结果
    $stats = Get-CacheStats -Cache $cache
    $total = $stats[0]
    $hits = $stats[1]
    $misses = $stats[2]
    $rate = $stats[3]
    Write-Host "`n=== 最终结果 ==="
    Write-Host "总访问次数: $total"
    Write-Host "命中次数: $hits"
    Write-Host "未命中次数: $misses"
    Write-Host "命中率: $($rate.ToString('0.00'))%"
    
    return $stats
}

function Compare-CacheConfigurations {
    Write-Host "`n=== 缓存配置比较 ==="
    
    # 不同缓存大小
    Write-Host "`n1. 不同缓存大小:"
    foreach ($size in @(128, 256, 512, 1024)) {
        Simulate-CacheHitRate -Pattern 2 -AccessCount 1000 -CacheSize $size -BlockSize 4 -Associativity 4
    }
    
    # 不同相联度
    Write-Host "`n2. 不同相联度:"
    foreach ($assoc in @(1, 2, 4, 8)) {
        Simulate-CacheHitRate -Pattern 2 -AccessCount 1000 -CacheSize 256 -BlockSize 4 -Associativity $assoc
    }
    
    # 不同块大小
    Write-Host "`n3. 不同块大小:"
    foreach ($block in @(4, 8, 16, 32)) {
        Simulate-CacheHitRate -Pattern 2 -AccessCount 1000 -CacheSize 256 -BlockSize $block -Associativity 4
    }
}

# 模拟不同访问模式
Simulate-CacheHitRate -Pattern 0 -AccessCount 1000  # 顺序访问
Simulate-CacheHitRate -Pattern 1 -AccessCount 1000  # 随机访问
Simulate-CacheHitRate -Pattern 2 -AccessCount 1000  # 局部性访问

# 比较不同缓存配置
Compare-CacheConfigurations
