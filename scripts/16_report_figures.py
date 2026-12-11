"""
16_report_figures.py — Share: the two report figures, drawn from saved exports (no database access).

Stage:        5 Share (plan step 5.1)
Usage:        python scripts/16_report_figures.py
Inputs:       exports/15_descriptive_more.txt (H2), exports/13_where.txt (P2)
Outputs:      docs/5_share/fig/fig1_weekday_hour.png, docs/5_share/fig/fig2_corners.png
Side effects: writes the two PNG files only
Requires:     pip install matplotlib
Colours:      plan §8 (casual #257DE0, member #F47230, ink #14213D, soft #4A5568); site types in figure 2 use their own palette (visitor #7B4FB0,
              member-busy #008C7A, other #A6761D), never the casual/member colours,, checked for colour-blind separation and contrast (validator, 2026-12-11)
Labels:       "visitor site" and "member-busy" (= in the 2025 member top 10, exports/13_where.txt P6) are analyst
              judgement [A] for the visitor label
"""
import re, sys, os
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
import os; src=os.path.join(os.path.dirname(__file__),'..','exports')+os.sep
INK='#14213D'; SOFT='#4A5568'; CAS='#257DE0'; MEM='#F47230'
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'axes.edgecolor':'#CBD2D9','axes.labelcolor':SOFT,'xtick.color':SOFT,'ytick.color':SOFT})
t=open(src+'15_descriptive_more.txt',encoding='utf-8-sig').read().replace('\r','')
b=t.split('\n\n')[2]
d={'casual':{},'member':{}}
for l in b.split('\n'):
    c=[x.strip() for x in l.split('|')]
    if c[0] in d: d[c[0]][int(c[1])]=float(c[3])
fig,ax=plt.subplots(figsize=(7.2,3.4),dpi=200)
h=list(range(24))
ax.plot(h,[d['member'][i] for i in h],color=MEM,lw=2)
ax.plot(h,[d['casual'][i] for i in h],color=CAS,lw=2)
ax.text(8.3,d['member'][8]+0.25,'Member: 8am peak 8.4%',color=INK,fontsize=9)
ax.text(17.3,d['member'][17]+0.1,'Member 11.9%',color=INK,fontsize=9)
ax.text(19.3,9.7,'Casual 11.0% at 17:00',color=INK,fontsize=9)
ax.text(5.6,d['casual'][8]-1.6,'Casual: small 8am rise (4.3%)',color=INK,fontsize=9)
ax.set_xticks([0,3,6,9,12,15,18,21]); ax.set_xticklabels(['0:00','3:00','6:00','9:00','12:00','15:00','18:00','21:00'])
ax.set_ylabel('% of the label\'s weekday trips')
for s in ('top','right'): ax.spines[s].set_visible(False)
ax.grid(axis='y',color='#EEF1F4',lw=0.8); ax.set_axisbelow(True)
fig.suptitle('Member trips peak at 8am and 5pm; casual trips have one main peak, at 5pm',x=0.01,ha='left',color=INK,fontsize=11,fontweight='bold')
fig.text(0.01,0.01,'Weekday trips (Mon–Fri) by start hour, 2025, Chicago time. Trips, not riders. Line labels: members orange, casual blue.',color=SOFT,fontsize=7.5)
fig.tight_layout(rect=(0,0.04,1,1)); os.makedirs(os.path.join(os.path.dirname(__file__),'..','docs','5_share','fig'),exist_ok=True); fig.savefig(os.path.join(os.path.dirname(__file__),'..','docs','5_share','fig','')+'fig1_weekday_hour.png'); plt.close(fig)

t=open(src+'13_where.txt',encoding='utf-8-sig').read().replace('\r','')
b=t.split('\n\n')[2]
rows=[]
for l in b.split('\n'):
    c=[x.strip() for x in l.split('|')]
    if len(c)>5 and c[-1].startswith('RECOMMENDED'): rows.append((c[0],int(c[1].replace(',',''))))
visitor={'Navy Pier','DuSable Lake Shore Dr & Monroe St','DuSable Lake Shore Dr & North Blvd','Millennium Park','Shedd Aquarium','Theater on the Lake','Dusable Harbor'}
rows=rows[::-1]
commuter={'Kingsbury St & Kinzie St','Canal St & Madison St'}
fig,ax=plt.subplots(figsize=(7.2,3.6),dpi=200)
y=range(len(rows))
ax.barh(list(y),[r[1] for r in rows],color=['#7B4FB0' if r[0] in visitor else ('#008C7A' if r[0] in commuter else '#A6761D') for r in rows],height=0.62)
for i,r in enumerate(rows):
    ax.text(r[1]+300,i,f"{r[1]:,}"+('   visitor site' if r[0] in visitor else ('   member-busy' if r[0] in commuter else '   other')),va='center',color=INK,fontsize=8)
ax.set_yticks(list(y)); ax.set_yticklabels([r[0] for r in rows],color=INK,fontsize=8.5)
ax.set_xlabel('Everyday-style casual trips starting or ending here, 2025')
for s in ('top','right'): ax.spines[s].set_visible(False)
ax.grid(axis='x',color='#EEF1F4',lw=0.8); ax.set_axisbelow(True); ax.set_xlim(0,40000)
fig.suptitle('7 of the 10 busiest corners for everyday-style casual trips are visitor sites',x=0.01,ha='left',color=INK,fontsize=12,fontweight='bold')
fig.text(0.01,0.01,'All 10 also in the 2024 top 20. Member-busy = in the member top 10 (not a trip purpose). Visitor-site labels are a judgement. Trips, not riders.',color=SOFT,fontsize=7.5)
fig.tight_layout(rect=(0,0.04,1,1)); os.makedirs(os.path.join(os.path.dirname(__file__),'..','docs','5_share','fig'),exist_ok=True); fig.savefig(os.path.join(os.path.dirname(__file__),'..','docs','5_share','fig','')+'fig2_corners.png'); plt.close(fig)
print(len(rows), d['member'][8], d['casual'][17])
