<#
缓存命中率模拟系统
#>

class CacheLine {
    [bool]$Valid
    [int64]$Tag
    [int32]$Data
    
    CacheLine() {
        $this.Valid = $false
        $this.Tag = 0
        $this.Data = 0
    }
}

class Cache {
    [int]$Size
    [int]$BlockSize
    [int]$Associativity
    [int]$Sets
    [int]$IndexBits
    [int]$OffsetBits
    [int]$TagBits
    [System.Collections.ArrayList]$Cache
    [int]$HitCount
    [int]$MissCount
    [int]$TotalCount
    
    Cache([int]$size, [int]$blockSize, [int]$associativity) {
        $this.Size = $size
        $this.BlockSize = $blockSize
        $this.Associativity = $associativity
        $this.Sets = $size / ($blockSize * $associativity)
        $this.IndexBits = [math]::Floor([math]::Log($this.Sets, 2))
        $this.OffsetBits = [math]::Floor([math]::Log($blockSize, 2))
        $this.TagBits = 32 - $this.IndexBits - $this.OffsetBits
        
        # 初始化缓存
        $this.Cache = New-Object System.Collections.ArrayList
        for ($i = 0; $i -lt $this.Sets; $i++) {
            $setLines = New-Object System.Collections.ArrayList
            for ($j = 0; $j -lt $associativity; $j++) {
                $setLines.Add((New-Object CacheLine)) | Out-Null
            }
            $this.Cache.Add($setLines) | Out-Null
        }
        
        # 统计信息
        $this.HitCount = 0
        $this.MissCount = 0
        $this.TotalCount = 0
    }
    
    [object] Access([int64]$addr, [bool]$isWrite, [int32]$data) {
        $this.TotalCount++
        
        # 计算索引、标签和偏移
        $index = ($addr -shr $this.OffsetBits) -band ((1 -shl $this.IndexBits) - 1)
        $tag = $addr -shr ($this.OffsetBits + $this.IndexBits)
        $offset = $addr -band ((1 -shl $this.OffsetBits) - 1)
        
        # 检查缓存命中
        $hit = $false
        $readData = 0
        
        foreach ($line in $this.Cache[$index]) {
            if ($line.Valid -and $line.Tag -eq $tag) {
                $hit = $true
                if (-not $isWrite) {
                    $readData = $line.Data
                } else {
                    $line.Data = $data
                }
                break
            }
        }
        
        if ($hit) {
            $this.HitCount++
        } else {
            $this.MissCount++
            # 替换策略：使用LRU（简化版）
            # 找到第一个无效行或替换第一行
            $replaceIdx = -1
            for ($i = 0; $i -lt $this.Associativity; $i++) {
                if (-not $this.Cache[$index][$i].Valid) {
                    $replaceIdx = $i
                    break
                }
            }
            if ($replaceIdx -eq -1) {
                $replaceIdx = 0  # 如果所有行都有效，替换第一行
            }
            
            # 更新缓存行
            $this.Cache[$index][$replaceIdx].Valid = $true
            $this.Cache[$index][$replaceIdx].Tag = $tag
            $this.Cache[$index][$replaceIdx].Data = if ($isWrite) { $data } else { 0xDEADBEEF }
        }
        
        return @($hit, $readData)
    }
    
    [double] GetHitRate() {
        if ($this.TotalCount -eq 0) {
            return 0
        }
        return ($this.HitCount / $this.TotalCount) * 100
    }
    
    [object] GetStats() {
        return @($this.TotalCount, $this.HitCount, $this.MissCount, $this.GetHitRate())
    }
}

class MemoryAccessGenerator {
    [int]$Pattern
    [int64]$Addr
    [int]$Counter
    
    MemoryAccessGenerator([int]$pattern) {
        $this.Pattern = $pattern
        $this.Addr = 0
        $this.Counter = 0
    }
    
    [object] Generate() {
        $this.Counter++
        
        # 25% 写操作
        $isWrite = $this.Counter % 8 -lt 2
        $data = $this.Counter
        
        if ($this.Pattern -eq 0) {
            # 顺序访问
            $addr = $this.Addr
            $this.Addr += 4
        } elseif ($this.Pattern -eq 1) {
            # 随机访问
            $addr = Get-Random -Minimum 0 -Maximum 0xFFFFFFFF
        } elseif ($this.Pattern -eq 2) {
            # 局部性访问
            if ($this.Counter % 16 -lt 12) {
                # 局部顺序访问
                $addr = $this.Addr
                $this.Addr += 4
            } else {
                # 随机跳转
                $addr = Get-Random -Minimum 0 -Maximum 0xFFFFFFFF
            }
        } else {
            $addr = $this.Addr
            $this.Addr += 4
        }
        
        return @($addr, $isWrite, $data)
    }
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
    $cache = New-Object Cache -ArgumentList $CacheSize, $BlockSize, $Associativity
    $generator = New-Object MemoryAccessGenerator -ArgumentList $Pattern
    
    # 模拟访问
    for ($i = 0; $i -lt $AccessCount; $i++) {
        $access = $generator.Generate()
        $addr = $access[0]
        $isWrite = $access[1]
        $data = $access[2]
        $cache.Access($addr, $isWrite, $data)
        
        # 每100次访问打印一次状态
        if (($i + 1) % 100 -eq 0) {
            $stats = $cache.GetStats()
            $total = $stats[0]
            $hits = $stats[1]
            $misses = $stats[2]
            $rate = $stats[3]
            Write-Host "访问 $($i+1): 总访问=$total, 命中=$hits, 未命中=$misses, 命中率=$($rate.ToString('0.00'))%"
        }
    }
    
    # 打印最终结果
    $stats = $cache.GetStats()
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
