#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
缓存命中率模拟系统
"""

class CacheLine:
    def __init__(self):
        self.valid = False
        self.tag = 0
        self.data = 0

class Cache:
    def __init__(self, size=256, block_size=4, associativity=4):
        """
        初始化缓存
        size: 缓存大小（字节）
        block_size: 块大小（字节）
        associativity: 相联度
        """
        self.size = size
        self.block_size = block_size
        self.associativity = associativity
        self.sets = size // (block_size * associativity)
        self.index_bits = (self.sets - 1).bit_length()
        self.offset_bits = (block_size - 1).bit_length()
        self.tag_bits = 32 - self.index_bits - self.offset_bits
        
        # 初始化缓存
        self.cache = []
        for _ in range(self.sets):
            set_lines = []
            for _ in range(associativity):
                set_lines.append(CacheLine())
            self.cache.append(set_lines)
        
        # 统计信息
        self.hit_count = 0
        self.miss_count = 0
        self.total_count = 0
    
    def access(self, addr, is_write=False, data=0):
        """
        访问缓存
        addr: 内存地址
        is_write: 是否为写操作
        data: 写入的数据
        返回: (是否命中, 读取的数据)
        """
        self.total_count += 1
        
        # 计算索引、标签和偏移
        index = (addr >> self.offset_bits) & ((1 << self.index_bits) - 1)
        tag = addr >> (self.offset_bits + self.index_bits)
        offset = addr & ((1 << self.offset_bits) - 1)
        
        # 检查缓存命中
        hit = False
        read_data = 0
        
        # 遍历组中的所有行
        for line in self.cache[index]:
            if line.valid and line.tag == tag:
                hit = True
                if not is_write:
                    read_data = line.data
                else:
                    line.data = data
                break
        
        if hit:
            self.hit_count += 1
        else:
            self.miss_count += 1
            # 替换策略：使用LRU（简化版）
            # 找到第一个无效行或替换第一行
            replace_idx = -1
            for i, line in enumerate(self.cache[index]):
                if not line.valid:
                    replace_idx = i
                    break
            if replace_idx == -1:
                replace_idx = 0  # 如果所有行都有效，替换第一行
            
            # 更新缓存行
            self.cache[index][replace_idx].valid = True
            self.cache[index][replace_idx].tag = tag
            self.cache[index][replace_idx].data = data if is_write else 0xDEADBEEF
        
        return hit, read_data
    
    def get_hit_rate(self):
        """
        获取命中率
        返回: 命中率（百分比）
        """
        if self.total_count == 0:
            return 0
        return (self.hit_count / self.total_count) * 100
    
    def get_stats(self):
        """
        获取统计信息
        返回: (总访问次数, 命中次数, 未命中次数, 命中率)
        """
        return self.total_count, self.hit_count, self.miss_count, self.get_hit_rate()

class MemoryAccessGenerator:
    def __init__(self, pattern=0):
        """
        内存访问模式生成器
        pattern: 访问模式
            0: 顺序访问
            1: 随机访问
            2: 局部性访问
        """
        self.pattern = pattern
        self.addr = 0
        self.counter = 0
    
    def generate(self):
        """
        生成内存访问
        返回: (地址, 是否为写操作, 写入数据)
        """
        self.counter += 1
        
        # 25% 写操作
        is_write = self.counter % 8 < 2
        data = self.counter
        
        if self.pattern == 0:
            # 顺序访问
            addr = self.addr
            self.addr += 4
        elif self.pattern == 1:
            # 随机访问
            import random
            addr = random.randint(0, 0xFFFFFFFF)
        elif self.pattern == 2:
            # 局部性访问
            if self.counter % 16 < 12:
                # 局部顺序访问
                addr = self.addr
                self.addr += 4
            else:
                # 随机跳转
                import random
                addr = random.randint(0, 0xFFFFFFFF)
        else:
            addr = self.addr
            self.addr += 4
        
        return addr, is_write, data

def simulate_cache_hit_rate(pattern=0, access_count=1000, cache_size=256, block_size=4, associativity=4):
    """
    模拟缓存命中率
    pattern: 访问模式
    access_count: 访问次数
    cache_size: 缓存大小（字节）
    block_size: 块大小（字节）
    associativity: 相联度
    返回: (总访问次数, 命中次数, 未命中次数, 命中率)
    """
    print(f"\n=== 缓存命中率模拟 ===")
    print(f"缓存配置: 大小={cache_size}B, 块大小={block_size}B, 相联度={associativity}")
    pattern_name = {0: "顺序访问", 1: "随机访问", 2: "局部性访问"}.get(pattern, "顺序访问")
    print(f"访问模式: {pattern_name}")
    print(f"访问次数: {access_count}")
    
    # 初始化缓存和访问生成器
    cache = Cache(size=cache_size, block_size=block_size, associativity=associativity)
    generator = MemoryAccessGenerator(pattern=pattern)
    
    # 模拟访问
    for i in range(access_count):
        addr, is_write, data = generator.generate()
        # 打印前10次访问的详细信息
        if i < 10:
            print(f"访问 {i+1}: 地址=0x{addr:08X}, 写操作={is_write}, 数据=0x{data:08X}")
        cache.access(addr, is_write, data)
        
        # 每100次访问打印一次状态
        if (i + 1) % 100 == 0:
            total, hits, misses, rate = cache.get_stats()
            print(f"访问 {i+1}: 总访问={total}, 命中={hits}, 未命中={misses}, 命中率={rate:.2f}%")
    
    # 打印最终结果
    total, hits, misses, rate = cache.get_stats()
    print(f"\n=== 最终结果 ===")
    print(f"总访问次数: {total}")
    print(f"命中次数: {hits}")
    print(f"未命中次数: {misses}")
    print(f"命中率: {rate:.2f}%")
    
    return total, hits, misses, rate

def compare_cache_configurations():
    """比较不同缓存配置的命中率"""
    print("\n=== 缓存配置比较 ===")
    
    # 不同缓存大小
    print("\n1. 不同缓存大小:")
    for size in [128, 256, 512, 1024]:
        simulate_cache_hit_rate(pattern=2, access_count=1000, cache_size=size, block_size=4, associativity=4)
    
    # 不同相联度
    print("\n2. 不同相联度:")
    for assoc in [1, 2, 4, 8]:
        simulate_cache_hit_rate(pattern=2, access_count=1000, cache_size=256, block_size=4, associativity=assoc)
    
    # 不同块大小
    print("\n3. 不同块大小:")
    for block in [4, 8, 16, 32]:
        simulate_cache_hit_rate(pattern=2, access_count=1000, cache_size=256, block_size=block, associativity=4)

if __name__ == "__main__":
    # 模拟不同访问模式，使用更大的缓存和块大小
    simulate_cache_hit_rate(pattern=0, access_count=1000, cache_size=1024, block_size=32, associativity=4)  # 顺序访问
    simulate_cache_hit_rate(pattern=1, access_count=1000, cache_size=1024, block_size=32, associativity=4)  # 随机访问
    simulate_cache_hit_rate(pattern=2, access_count=1000, cache_size=1024, block_size=32, associativity=4)  # 局部性访问
    
    # 比较不同缓存配置
    compare_cache_configurations()
