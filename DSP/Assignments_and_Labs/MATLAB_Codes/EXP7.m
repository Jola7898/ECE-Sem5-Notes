clc;
clear all;
close all;
%Low pass Filter
[N,Wn]=buttord(2,4,3,15, 's');
[b,a]=butter(N,Wn,'s');
[num,den]=bilinear(b,a,1);
figure;
freqz(num,den);
%High Pass Filter
[N,Wn]=buttord(2,4,3,15, 's');
[b,a]=butter(N,Wn,'high','s');
[num,den]=bilinear(b,a,1);
figure;
freqz(num,den);
