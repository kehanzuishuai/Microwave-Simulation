"""读取本作业 HFSS 导出的复数 S 参数，在提交目录下生成报告图表。
运行环境为 Windows、Python 3、NumPy 和 Matplotlib。
"""
from pathlib import Path
import csv
import re
import numpy as np
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon

root = Path(__file__).resolve().parents[1] / '仿真文件'
out=root/'数据分析图表'
out.mkdir(exist_ok=True)
navy, blue, teal, orange = 'black', '#215fb1', '#008875', '#df6022'
mpl.rcParams.update({'font.family':['Times New Roman','SimSun'],'font.size':10,'axes.spines.top':False,
    'axes.spines.right':False,'axes.spines.left':False,'axes.edgecolor':'#8da5b4',
    'axes.unicode_minus':False,'text.color':navy,'axes.labelcolor':navy,
    'xtick.color':navy,'ytick.color':navy,'mathtext.fontset':'custom','mathtext.rm':'Times New Roman','mathtext.it':'Times New Roman:italic','mathtext.bf':'Times New Roman:bold','axes.axisbelow':True})

def read_matrix(prefix):
    def read(part):
        with (root/'仿真数据'/f'{prefix}SParams_{part}.csv').open(encoding='utf-8-sig',newline='') as file:
            rows = [row for row in csv.reader(file) if row]
        cols = [re.search(r'S\(([^,]+),([^)]+)\)',h).groups() for h in rows[0][1:]]
        arr = np.array(rows[1:],float)
        return arr[:,0],dict(zip(cols,arr[:,1:].T))
    f,reals = read('real')
    fi,imag = read('imag')
    assert np.array_equal(f,fi) and reals.keys()==imag.keys()
    order = sorted({k[0] for k in reals})
    mat = np.array([[reals[u,v]+1j*imag[u,v] for v in order] for u in order]).transpose(2,0,1)
    assert np.allclose(mat.conj().transpose(0,2,1)@mat,np.eye(len(order)),atol=1e-7)
    return f,mat

def save(fig,name):
    fig.savefig(out/(name+'.png'),dpi=275,bbox_inches='tight',pad_inches=.07)
    plt.close(fig)

def sweep(ax,unit):
    ax.set(xlim=(8.2,12.4),xticks=[8.2,9,10,11,12,12.4],xlabel='频率（GHz）',ylabel=unit)
    ax.set_xticklabels(['8.2','9','10','11','12','12.4'])
    ax.grid(axis='y',color='#d9e3ea',lw=.7)
    ax.axvline(10,ls=':',color='#697c89',lw=1)
    ax.tick_params(length=0,pad=5)

f,S=read_matrix('')
fd,D=read_matrix('Dual_')
s=S[np.argmin(abs(f-10))]
p=abs(S[:,:,2])**2
amp=20*np.log10(abs(S[:,0,2]/S[:,1,2]))
phase=np.angle(S[:,0,2]/S[:,1,2],deg=True)
print('10 GHz',s,'max errors',max(abs(amp)),max(abs(phase)))
print('14 GHz, P3 inputs',abs(D[5,:,-2:])**2)
fig,ax=plt.subplots(figsize=(7.3,3.15))
for i,j,c,ls,marker in [(0,0,blue,'-',''),(1,1,teal,'--','^'),(2,2,orange,'-','s'),(0,1,'#304b72','-.',''),(0,2,'#7649b2','-',''),(1,2,'#bc3366','--','o')]:
    ax.plot(f,20*np.log10(abs(S[:,i,j])),color=c,ls=ls,lw=1.65,marker=marker,
        ms=3,markevery=4,mfc='white',label='$S_{%d%d}$'%(i+1,j+1))
sweep(ax,'幅度（dB）')
ax.set_ylim(-15,0)
ax.legend(ncol=6,loc='lower center',bbox_to_anchor=(.5,1.005),frameon=False,columnspacing=1.2,fontsize=11)
save(fig,'单模散射参数')

fig,axs=plt.subplots(2,1,figsize=(7.3,4.20),sharex=True)
for ax,y,unit,c in zip(axs,[amp,phase],['幅度差（dB）','相位差（°）'],[teal,blue]):
    sweep(ax,unit)
    ax.axhline(0,c='#99aab5',lw=1)
    ax.plot(f,y,c=c,lw=2)
    ax.scatter([10],[y[18]],color=orange,zorder=4,s=37,edgecolor='white',lw=0.9)
    offset=(9,-14) if y[18]<0 else (10,9)
    ax.annotate(f'{y[18]:+.3f}',(10,y[18]),xytext=offset,textcoords='offset points',color=navy)
axs[0].set_xlabel('')
axs[0].set_yticks([-.1,0,.1])
axs[1].set_yticks([-2,-1,0,1])
axs[1].set_ylim(-2.05,1.08)
fig.subplots_adjust(hspace=.21)
save(fig,'两路幅相误差')

fig,ax=plt.subplots(figsize=(7.3,2.95))
ax.stackplot(f,*p.T*100,colors=['#80b8ef','#75d4c3','#ffc28c'],edgecolor='white',linewidth=1.0)
sweep(ax,'入射功率占比（%）')
ax.set_ylim(0,100)
for y,label,col in [(16,'P1 输出','white'),(49,'P2 输出','white'),(83,'P3 反射',navy)]:
    ax.text(9.05,y,label,ha='center',va='center',color=navy,fontsize=11)
save(fig,'功率分配')

phi=np.arange(361)
power=abs(s[2,0]+s[2,1]*np.exp(1j*np.deg2rad(phi)))**2/2
print('P3 W',power[[0,90,180,270]],10*np.log10(power[0]/power[180]))
fig,ax=plt.subplots(figsize=(7.2,3.10))
from matplotlib.colors import LinearSegmentedColormap
patch=ax.fill_between(phi,0,power,color='none')
grad=ax.imshow(np.linspace(0,1,256).reshape(-1,1),extent=(0,360,0,.7),origin='lower',aspect='auto',cmap=LinearSegmentedColormap.from_list('wave',['#f1f8ff','#99c9fc']),zorder=0)
grad.set_clip_path(patch.get_paths()[0],transform=ax.transData)
ax.plot(phi,power,c=blue,lw=2)
ax.set(xlim=(0,360),ylim=(0,.73),xticks=[0,90,180,270,360],
    yticks=[0,.2,.4,.6],xlabel='P2 相对于 P1 的输入相位差（°）',ylabel='P3 输出功率（W）')
ax.grid(axis='y',color='#d9e3ea',lw=.7)
ax.scatter([0,180,360],power[[0,180,360]],color=orange,clip_on=False,zorder=4)
ax.text(34,.65,'同相  0.667 W',color=navy)
ax.text(180,.128,'反相  14.93 μW',ha='center',color=navy)
save(fig,'合成相位扫描')

fig,ax=plt.subplots(figsize=(7.4,3.05))
outline=[(-35,0),(0,0),(0,-35),(22.86,-35),(22.86,0),(57.86,0),(57.86,22.86),(-35,22.86)]
ax.add_patch(Polygon(outline,facecolor='#e1effa',edgecolor='#204670',lw=1.7))
ax.plot([-35,57.86],[11.43,11.43],ls='-.',color='#9cadb9',lw=.8)
ax.plot([11.43,11.43],[-35,24],ls='-.',color='#9cadb9',lw=.8)
for start,end,col in [((-35,0),(-35,22.86),'#d43c3c'),((57.86,0),(57.86,22.86),'#159a5e'),((0,-35),(22.86,-35),blue)]:
    ax.plot(*zip(start,end),color=col,lw=4,solid_capstyle='butt')
for x,y,label,col in [(-45,11.43,'P1  ②','#d43c3c'),(68,11.43,'P2  ③',teal),(11.43,-41,'P3  ④',blue)]:
    ax.text(x,y,label,color=navy,ha='center',va='center',fontsize=12,weight='bold')
for x,y,dx,dy in [(11.43,-29,0,28),(0,11.43,-27,0),(22.86,11.43,27,0)]:
    ax.arrow(x,y,dx,dy,width=.43,head_width=3.2,head_length=4,length_includes_head=True,color='#1878b8')
for x1,x2,txt in [(-35,0,'35.00'),(0,22.86,'22.86'),(22.86,57.86,'35.00')]:
    ax.annotate('',xy=(x1,29),xytext=(x2,29),arrowprops={'arrowstyle':'<->','color':navy,'lw':.8})
    ax.plot([x1,x1],[23,31],color=navy,lw=.65)
    ax.text((x1+x2)/2,32,txt,ha='center',fontsize=9)
ax.plot([57.86,57.86],[23,31],color=navy,lw=.65)
ax.annotate('',xy=(29,0),xytext=(29,-35),arrowprops={'arrowstyle':'<->','color':navy,'lw':.8})
ax.plot([23,31],[-35,-35],color=navy,lw=.65)
ax.text(31,-18,'35.00',fontsize=9)
ax.text(-47,-28,'mm',fontsize=9,color=navy)
ax.set_aspect('equal')
ax.set(xlim=(-56,79),ylim=(-46,39))
ax.axis('off')
save(fig,'结构与端口')

fig,ax=plt.subplots(figsize=(7.3,2.95))
power_modes=abs(D[:,:,4])**2*100
for cols,label,col,style in [([0,2],'P1 + P2   TE$_{10}$',blue,'--'),([1,3],'P1 + P2   TE$_{20}$',teal,'-'),([4,5],'P3 反射',orange,'-.')]:
    ax.plot(fd,power_modes[:,cols].sum(axis=1),style,color=col,label=label,lw=2,marker={'--':'o','-':'s','-.':'^'}[style],ms=4,mfc='white',mew=1.4)
ax.set(xlim=(13.5,14.5),ylim=(0,100),xticks=fd,yticks=[0,25,50,75,100],
       xlabel='频率（GHz）',ylabel='功率占比（%）')
ax.grid(axis='y',color='#d9e3ea',lw=.7)
ax.legend(loc='lower center',bbox_to_anchor=(.5,1),ncol=3,frameon=False)
ax.tick_params(length=0,pad=5)
save(fig,'双模功率分配')


# 网格收敛和最大 ΔS
mpl.rcdefaults()
(root/"仿真原图").mkdir(exist_ok=True)
plt.rcParams.update({'font.family':['Times New Roman','SimSun'],'font.size':13,'axes.spines.top':False,'axes.spines.right':False})
fig,(a,b)=plt.subplots(1,2,figsize=(8.48,5),gridspec_kw={'wspace':.48})
for ax in (a,b):
 ax.set_axisbelow(True);ax.grid(axis='y',lw=.7,color='#dae2ec');ax.spines['left'].set_visible(False);ax.tick_params(length=0,pad=6)
for i,(prefix,col) in enumerate([('Single','#1e60ae'),('Dual','#008670')]):
 s=((root/"仿真数据")/(prefix+'Mode_convergence.txt')).read_text()
 y=sorted(set(int(float(x)) for x in re.findall(r'SolvedElements\(([^,]+)',s)))
 v=float(re.search(r'MaxMagDeltaS\(([^,]+)',s)[1])
 print(y,v)
 a.plot([1,2],y,'o-',color=col,lw=2.2,ms=7)
 for x,j in enumerate(y,1):a.annotate(str(j),(x,j),xytext=(0,10),textcoords='offset points',ha='center')
 b.bar(i,v,width=.51,color=col)
 b.text(i,v+.0006,f'{v:.6f}',ha='center')
a.set(xlim=(.63,2.37),ylim=(500,2600),xticks=[1,2],xticklabels=['第 1 轮','第 2 轮'],ylabel='网格单元数')
a.legend(['单模','双模'],ncol=2,loc='upper center',bbox_to_anchor=(.5,1.15),frameon=False)
b.set(xticks=[0,1],xticklabels=['单模','双模'],ylim=(0,.023),yticks=[0,.005,.01,.015,.02],ylabel='第 2 轮最大 ΔS',xlim=(-.55,1.55))
b.axhline(.02,color='#d76023',ls='--',lw=1.7,label='收敛阈值  0.02')
b.legend(loc='upper center',bbox_to_anchor=(.5,1.15),frameon=False)
fig.subplots_adjust(left=.112,right=.98,bottom=.13,top=.85)
plt.savefig(root/'仿真原图'/'06_Adaptive_Convergence.png',dpi=255)

plt.close(fig)
