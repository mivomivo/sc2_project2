#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Tue Dec  8 15:58:11 2026

@author: mivomivo
"""

import numpy as np
import matplotlib.pyplot as plt

fig, ax=plt.subplots(1,2)

## Magnetic analyzing:
a=np.arange(0,2*np.pi,0.005)
datam1=np.loadtxt('../run/outputm.dat')

m=datam1[len(datam1)-1,0]
datam=np.delete(datam1,len(datam1)-1,0)
n=len(datam)-1
    
ax[1].set_box_aspect(1)
ax[1].plot((1.5+0.05)*np.cos(a),(1.5+0.05)*np.sin(a),color='grey')
ax[1].plot((1.5-0.05)*np.cos(a),(1.5-0.05)*np.sin(a),color='grey')
ax[1].plot(datam[:,1],datam[:,2],color='red',alpha=0.9,linewidth=0.8)

if m==1:
    color='blue'
    title='Detection'
    shape='x'
else:
    color='red'
    title='Collision'
    shape='+'
    
ax[1].plot(datam[n,1],datam[n,2],shape,color=color,alpha=0.8,markersize=14,label=title)

ax[1].set_xlim(0,1.6)
ax[1].set_ylim(0,1.6)
ax[1].set_xticks([])
ax[1].set_yticks([])
ax[1].set_xticklabels([])
ax[1].set_yticklabels([])
ax[1].set_title('Magnetic filter')
ax[1].legend()

## Electrostatic analyzing: 
b=np.arange(np.pi/2,np.pi/2+np.pi/6,0.005)
datae1=np.loadtxt('../run/outpute.dat')

e=datae1[len(datae1)-1,0]
datae=np.delete(datae1,len(datae1)-1,0)
n=len(datae)-1

ax[0].set_box_aspect(1)
ax[0].plot((1.2+0.01)*np.cos(b),(1.2+0.01)*np.sin(b),color='grey')
ax[0].plot((1.2-0.01)*np.cos(b),(1.2-0.01)*np.sin(b),color='grey')
ax[0].plot(datae[:,1],datae[:,2],color='red',alpha=0.9,linewidth=0.8,label='Trajectory of particle')

if e==1:
    color='blue'
    title='Detection'
    shape='x'
else:
    color='red'
    title='Collision'
    shape='+'
    
ax[0].plot(datae[n,1],datae[n,2],shape,color=color,alpha=0.8,markersize=14,label=title)

ax[0].set_xlim(-0.65,0)
ax[0].set_ylim(0.58,1.23)
ax[0].set_xticks([])
ax[0].set_yticks([])
ax[0].set_xticklabels([])
ax[0].set_yticklabels([])
ax[0].set_title('Electrostatic filter')
ax[0].legend()


fig.savefig('../run/Plots/plot.png')