clc;
clear;
close all;

%    fuzzy  اینو تو کامند ویندو داریم میخوایم از اینجا بهش مقدار بدیم
%    fuzzy (fis) و اینجوری فراخونی میکنیم

%% Creat Fuzzy Structure

fisName='My First FIS';
fisType='mamdani';
andMethod='min';
orMethod='max';
impMethod='min';
aggMethod='max';
defuzzMethod='bisector';

fis = mamfis('Name', fisName, ...
    'AndMethod', andMethod, ...
    'OrMethod', orMethod, ...
    'ImplicationMethod', impMethod, ...
    'AggregationMethod', aggMethod, ...
    'DefuzzificationMethod', defuzzMethod);

%% Add Variables

fis = addInput(fis, [0 140], 'Name', 'Velocity');
 %----------------- membership functon----------------%

 fis = addMF(fis, 'Velocity', 'trapmf', [-1e6 -1e6 30 50], 'Name', 'LS');
fis = addMF(fis, 'Velocity', 'trapmf', [30 50 70 90], 'Name', 'MS');
fis = addMF(fis, 'Velocity', 'trapmf', [70 90 1e6 1e6], 'Name', 'HS');


fis = addInput(fis, [0 50], 'Name', 'Distance');
 %----------------- membership functon----------------%

fis = addMF(fis, 'Distance', 'trapmf', [-1e6 -1e6 5 15], 'Name', 'SD');
fis = addMF(fis, 'Distance', 'trapmf', [5 15 25 35], 'Name', 'MD');
fis = addMF(fis, 'Distance', 'trapmf', [25 35 50 50], 'Name', 'LD');


fis = addOutput(fis, [-1 1], 'Name', 'Acceleration');
 %----------------- membership functon----------------%

fis = addMF(fis, 'Acceleration', 'trapmf', [-1e6 -1e6 -0.8 -0.6], 'Name', 'NB');
fis = addMF(fis, 'Acceleration', 'trapmf', [-0.8 -0.6 -0.4 0.2], 'Name', 'N');
fis = addMF(fis, 'Acceleration', 'trapmf', [-0.4 -0.2 0.2 0.4], 'Name', 'ZR');
fis = addMF(fis, 'Acceleration', 'trapmf', [0.2 0.4 0.6 0.8], 'Name', 'P');
fis = addMF(fis, 'Acceleration', 'trapmf', [0.6 0.8 1e6 1e6], 'Name', 'PB');

%% Add Rules

Rules = [1 1 3 1 1
         1 2 4 1 1
         1 3 5 1 1
         2 1 2 1 1
         2 2 3 1 1
         2 3 4 1 1
         3 1 1 1 1
         3 2 2 1 1
         3 3 3 1 1
         ];

fis = addRule(fis, Rules);

%% Plots

% surfview(fis);
% ruleview(fis);
%  plotfis(fis);
% plotmf(fis, 'input', 1);


%% evaluate

% میخوام ببینم به ازای ورودی های 20 و 45 چه خروجی ای میگیرم
%تو خود جی یو ای هم اگه این ورودی ها رو بدی همین نتیجه رو باید بگیری

evalfis(fis, [20, 45])

% خروجی نسبت به یک ورودی
% بازم تو جی یو ای هست

Distance = 40;
Velocity = linspace(0, 140, 1000);
Inputs = [Velocity', Distance*ones(length(Velocity),1)];
Acceleration = evalfis(fis, Inputs);
plot(Velocity, Acceleration);

%% Save

FileName = 'MyFis.fis';

writeFIS(fis, FileName);

%% Read
% توی کامند ویندو اینو بزنی برات فایلی که نوشتیو میخونه
% و توی ام قرار میده
% m = readfis('MyFis');
% میتونی بنویسی بعدا:
%fuzzy(m)
% و برات بازش کنه
%% Membership Func Change

% اگر بخوام تابع ممبرشیپ فانکشنم رو عوض کنم
% مثلا میخوام گوسیش کنم. میتونم از دستور زیر استفاده کنم
% دستور قدیمیش mf2mfبوده الانم اینو سرچ کنی زده که جدیدش چجوریه
fis = readfis('MyFis');
fis.Inputs(1).MembershipFunctions(2).Type = 'gaussmf';

% الان اگه fuzzy(fis)
% رو بزنی تو کامند ویندو میبینی که تابع تعلق دومی از ورودی اولت گوسی شده

