<#
Cache Hit Rate Simulation System
Using functions and hashtables to avoid class definition syntax issues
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
    
    # Initialize cache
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
    
    # Calculate index, tag, and offset
    $index = ($Addr -shr $Cache.OffsetBits) -band ((1 -shl $Cache.IndexBits) - 1)
    $tag = $Addr -shr ($Cache.OffsetBits + $Cache.IndexBits)
    $offset = $Addr -band ((1 -shl $Cache.OffsetBits) - 1)
    
    # Check for cache hit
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
        # Replacement policy: LRU (simplified)
        # Find first invalid line or replace first line
        $replaceIdx = -1
        for ($i = 0; $i -lt $Cache.Associativity; $i++) {
            if (-not $Cache.Cache[$index][$i].Valid) {
                $replaceIdx = $i
                break
            }
        }
        if ($replaceIdx -eq -1) {
            $replaceIdx = 0  # If all lines are valid, replace first line
        }
        
        # Update cache line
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
    
    # 25% write operations
    $isWrite = $Generator.Counter % 8 -lt 2
    $data = $Generator.Counter
    
    if ($Generator.Pattern -eq 0) {
        # Sequential access
        $addr = $Generator.Addr
        $Generator.Addr += 4
    } elseif ($Generator.Pattern -eq 1) {
        # Random access
        $addr = Get-Random -Minimum 0 -Maximum 0xFFFFFFFF
    } elseif ($Generator.Pattern -eq 2) {
        # Locality access
        if ($Generator.Counter % 16 -lt 12) {
            # Local sequential access
            $addr = $Generator.Addr
            $Generator.Addr += 4
        } else {
            # Random jump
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
    
    Write-Host "`n=== Cache Hit Rate Simulation ==="
    Write-Host "Cache Configuration: Size=${CacheSize}B, Block Size=${BlockSize}B, Associativity=${Associativity}"
    $patternName = switch ($Pattern) {
        0 { "Sequential Access" }
        1 { "Random Access" }
        2 { "Locality Access" }
        default { "Sequential Access" }
    }
    Write-Host "Access Pattern: $patternName"
    Write-Host "Access Count: $AccessCount"
    
    # Initialize cache and access generator
    $cache = New-Cache -Size $CacheSize -BlockSize $BlockSize -Associativity $Associativity
    $generator = New-MemoryAccessGenerator -Pattern $Pattern
    
    # Simulate accesses
    for ($i = 0; $i -lt $AccessCount; $i++) {
        $access = Generate-MemoryAccess -Generator $generator
        $addr = $access[0]
        $isWrite = $access[1]
        $data = $access[2]
        Access-Cache -Cache $cache -Addr $addr -IsWrite $isWrite -Data $data
        
        # Print status every 100 accesses
        if (($i + 1) % 100 -eq 0) {
            $stats = Get-CacheStats -Cache $cache
            $total = $stats[0]
            $hits = $stats[1]
            $misses = $stats[2]
            $rate = $stats[3]
            Write-Host "Access $($i+1): Total=$total, Hits=$hits, Misses=$misses, Hit Rate=$($rate.ToString('0.00'))%"
        }
    }
    
    # Print final results
    $stats = Get-CacheStats -Cache $cache
    $total = $stats[0]
    $hits = $stats[1]
    $misses = $stats[2]
    $rate = $stats[3]
    Write-Host "`n=== Final Results ==="
    Write-Host "Total Accesses: $total"
    Write-Host "Hits: $hits"
    Write-Host "Misses: $misses"
    Write-Host "Hit Rate: $($rate.ToString('0.00'))%"
    
    return $stats
}

function Compare-CacheConfigurations {
    Write-Host "`n=== Cache Configuration Comparison ==="
    
    # Different cache sizes
    Write-Host "`n1. Different Cache Sizes:"
    foreach ($size in @(128, 256, 512, 1024)) {
        Simulate-CacheHitRate -Pattern 2 -AccessCount 1000 -CacheSize $size -BlockSize 4 -Associativity 4
    }
    
    # Different associativity
    Write-Host "`n2. Different Associativity:"
    foreach ($assoc in @(1, 2, 4, 8)) {
        Simulate-CacheHitRate -Pattern 2 -AccessCount 1000 -CacheSize 256 -BlockSize 4 -Associativity $assoc
    }
    
    # Different block sizes
    Write-Host "`n3. Different Block Sizes:"
    foreach ($block in @(4, 8, 16, 32)) {
        Simulate-CacheHitRate -Pattern 2 -AccessCount 1000 -CacheSize 256 -BlockSize $block -Associativity 4
    }
}

# Simulate different access patterns
Simulate-CacheHitRate -Pattern 0 -AccessCount 1000  # Sequential access
Simulate-CacheHitRate -Pattern 1 -AccessCount 1000  # Random access
Simulate-CacheHitRate -Pattern 2 -AccessCount 1000  # Locality access

# Compare different cache configurations
Compare-CacheConfigurations
