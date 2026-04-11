#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
16MB L3缓存命中率模拟系统（短版本）
配置参数：
- 缓存大小：16MB
- 块大小：64B
- 相联度：16-way
"""

class CacheLine:
    def __init__(self):
        self.valid = False
        self.tag = 0
        self.data = 0

class Cache:
    def __init__(self, size=16*1024*1024, block_size=64, associativity=16):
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
        hit_index = -1
        
        # 遍历组中的所有行
        for i, line in enumerate(self.cache[index]):
            if line.valid and line.tag == tag:
                hit = True
                hit_index = i
                if not is_write:
                    read_data = line.data
                else:
                    line.data = data
                break
        
        if hit:
            self.hit_count += 1
            # LRU策略：将命中的行移到最前面
            if hit_index > 0:
                hit_line = self.cache[index].pop(hit_index)
                self.cache[index].insert(0, hit_line)
        else:
            self.miss_count += 1
            # 替换策略：LRU（替换最久未使用的行）
            # 移除最后一行（最久未使用）
            self.cache[index].pop()
            # 添加新行到最前面
            new_line = CacheLine()
            new_line.valid = True
            new_line.tag = tag
            new_line.data = data if is_write else 0xDEADBEEF
            self.cache[index].insert(0, new_line)
        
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

def simulate_l3_cache_hit_rate(pattern=0, access_count=10000):
    """
    模拟16MB L3缓存命中率
    pattern: 访问模式
    access_count: 访问次数
    返回: (总访问次数, 命中次数, 未命中次数, 命中率)
    """
    # L3缓存配置
    cache_size = 16 * 1024 * 1024  # 16MB
    block_size = 64  # 64B
    associativity = 16  # 16-way
    
    print(f"\n=== 16MB L3缓存命中率模拟 ===")
    print(f"缓存配置: 大小={cache_size//1024//1024}MB, 块大小={block_size}B, 相联度={associativity}")
    pattern_name = {0: "顺序访问", 1: "随机访问", 2: "局部性访问"}.get(pattern, "顺序访问")
    print(f"访问模式: {pattern_name}")
    print(f"访问次数: {access_count}")
    
    # 初始化缓存和访问生成器
    cache = Cache(size=cache_size, block_size=block_size, associativity=associativity)
    generator = MemoryAccessGenerator(pattern=pattern)
    
    # 模拟访问
    for i in range(access_count):
        addr, is_write, data = generator.generate()
        cache.access(addr, is_write, data)
        
        # 每1000次访问打印一次状态
        if (i + 1) % 1000 == 0:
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

def compare_access_patterns():
    """比较不同访问模式的命中率"""
    print("\n=== 不同访问模式比较 ===")
    
    # 顺序访问
    simulate_l3_cache_hit_rate(pattern=0, access_count=10000)
    
    # 随机访问
    simulate_l3_cache_hit_rate(pattern=1, access_count=10000)
    
    # 局部性访问
    simulate_l3_cache_hit_rate(pattern=2, access_count=10000)

if __name__ == "__main__":
    # 比较不同访问模式
    compare_access_patterns()