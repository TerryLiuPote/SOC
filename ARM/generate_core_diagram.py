#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
生成SoC核心规模图
"""

import matplotlib.pyplot as plt
import matplotlib.patches as patches
import numpy as np

# 设置中文字体
plt.rcParams['font.sans-serif'] = ['SimHei']  # 用来正常显示中文标签
plt.rcParams['axes.unicode_minus'] = False  # 用来正常显示负号

def generate_core_diagram():
    """生成SoC核心规模图"""
    # 创建画布
    fig, ax = plt.subplots(figsize=(12, 8))
    
    # 设置背景色
    ax.set_facecolor('#f0f0f0')
    
    # 绘制SoC边界
    soc_width = 10
    soc_height = 6
    soc_rect = patches.Rectangle((0, 0), soc_width, soc_height, 
                                linewidth=2, edgecolor='black', 
                                facecolor='none')
    ax.add_patch(soc_rect)
    
    # 绘制x925核心集群（上方）
    x925_count = 10
    x925_width = 1.8
    x925_height = 1.2
    x925_start_x = (soc_width - (x925_count // 2) * (x925_width + 0.2)) / 2
    x925_start_y = 4
    
    for i in range(x925_count):
        x = x925_start_x + (i % 5) * (x925_width + 0.2)
        y = x925_start_y - (i // 5) * (x925_height + 0.2)
        
        # 绘制核心
        core_rect = patches.Rectangle((x, y), x925_width, x925_height, 
                                    linewidth=1, edgecolor='blue', 
                                    facecolor='lightblue')
        ax.add_patch(core_rect)
        
        # 添加核心标签
        plt.text(x + x925_width/2, y + x925_height/2, f'x925\n({i+1})', 
                ha='center', va='center', fontsize=10, color='blue')
    
    # 绘制a78c核心集群（下方）
    a78c_count = 10
    a78c_width = 1.8
    a78c_height = 1.2
    a78c_start_x = (soc_width - (a78c_count // 2) * (a78c_width + 0.2)) / 2
    a78c_start_y = 1.5
    
    for i in range(a78c_count):
        x = a78c_start_x + (i % 5) * (a78c_width + 0.2)
        y = a78c_start_y - (i // 5) * (a78c_height + 0.2)
        
        # 绘制核心
        core_rect = patches.Rectangle((x, y), a78c_width, a78c_height, 
                                    linewidth=1, edgecolor='green', 
                                    facecolor='lightgreen')
        ax.add_patch(core_rect)
        
        # 添加核心标签
        plt.text(x + a78c_width/2, y + a78c_height/2, f'a78c\n({i+1})', 
                ha='center', va='center', fontsize=10, color='green')
    
    # 绘制总线和连接
    # 水平总线
    bus_y = 3.2
    plt.plot([0.5, soc_width - 0.5], [bus_y, bus_y], 'k-', linewidth=2)
    
    # 垂直连接
    for i in range(5):
        x = x925_start_x + i * (x925_width + 0.2) + x925_width/2
        plt.plot([x, x], [x925_start_y - x925_height, bus_y], 'k-', linewidth=1)
        plt.plot([x, x], [bus_y, a78c_start_y + a78c_height], 'k-', linewidth=1)
    
    # 添加标签
    plt.text(soc_width/2, soc_height + 0.2, '10核x925 + 10核a78c SoC核心规模图', 
            ha='center', va='bottom', fontsize=14, fontweight='bold')
    
    plt.text(soc_width/2, 3.8, 'x925 (Blackhawk) 核心集群', 
            ha='center', va='center', fontsize=12, fontweight='bold', color='blue')
    
    plt.text(soc_width/2, 2.5, 'AMBA AXI4 总线', 
            ha='center', va='center', fontsize=12, fontweight='bold')
    
    plt.text(soc_width/2, 0.8, 'a78c (Herculesp) 核心集群', 
            ha='center', va='center', fontsize=12, fontweight='bold', color='green')
    
    # 设置坐标轴范围
    ax.set_xlim(-0.5, soc_width + 0.5)
    ax.set_ylim(-0.5, soc_height + 0.5)
    
    # 隐藏坐标轴
    ax.axis('off')
    
    # 调整布局
    plt.tight_layout()
    
    # 保存图表
    plt.savefig('soc_core_diagram.png', dpi=300, bbox_inches='tight')
    
    # 显示图表
    plt.show()

if __name__ == "__main__":
    generate_core_diagram()
