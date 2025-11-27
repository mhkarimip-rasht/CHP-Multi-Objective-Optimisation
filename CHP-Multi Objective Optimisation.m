clc;
clear;
close all;

%% Problem Definition

CostFunction=@(x) MOP3(x);      % Cost Function

nVar=3;                  % Number of Decision Variables

VarSize=[1 nVar];   % Size of Decision Variables Matrix

% Number of Objective Functions
nObj=2;

%% NSGA-II Parameters

MaxIt=10;      % Maximum Number of Iterations

nPop=20;        % Population Size

pCrossover=0.7;                                          % Crossover Percentage
nCrossover=2*round(pCrossover*nPop/2);  % Number of Parnets (Offsprings)

pMutation=0.4;                                            % Mutation Percentage
nMutation=round(pMutation*nPop);           % Number of Mutants

mu=0.02;                                   % Mutation Rate

sigma(1)=0.1*(4);  % Mutation Step Size
sigma(2)=0.1*(6);
sigma(3)=0.1*(4);

%% Initialization

empty_individual.Position=[];
empty_individual.Cost=[];
empty_individual.Rank=[];
empty_individual.DominationSet=[];
empty_individual.DominatedCount=[];
empty_individual.CrowdingDistance=[];

pop=repmat(empty_individual,nPop,1);

for i=1:nPop
    x11=unifrnd(0,4);
    x22=unifrnd(-3,3);
    x33=unifrnd(-2,2);
    pop(i).Position=[x11 x22 x33];
    
    pop(i).Cost=CostFunction(pop(i).Position);
    
end
% Non-Dominated Sorting
[pop F]=NonDominatedSorting(pop);

% Calculate Crowding Distance
pop=CalcCrowdingDistance(pop,F);

% Sort Population
[pop F]=SortPopulation(pop);
%% NSGA-II Main Loop

for it=1:MaxIt
    % Crossover
    popc=repmat(empty_individual,nCrossover/2,2);
    for k=1:nCrossover/2
        
        i1=randi([1 nPop]);
        p1=pop(i1);
        
        i2=randi([1 nPop]);
        p2=pop(i2);
        
        [popc(k,1).Position popc(k,2).Position]=Crossover(p1.Position,p2.Position);
        
        popc(k,1).Cost=CostFunction(popc(k,1).Position);
        popc(k,2).Cost=CostFunction(popc(k,2).Position);
        
    end
    popc=popc(:);
    % Mutation
    popm=repmat(empty_individual,nMutation,1);
    for k=1:nMutation
        
        i=randi([1 nPop]);
        p=pop(i);
    
        M11=Mutate(p.Position(1),mu,sigma(1),0,4);
        M22=Mutate(p.Position(2),mu,sigma(2),-3,3);
        M33=Mutate(p.Position(3),mu,sigma(3),-2,2);
        popm(k).Position=[M11 M22 M33];
        
        popm(k).Cost=CostFunction(popm(k).Position);
        
    end
    
 % Merge
    pop=[pop
         popc
         popm];

end

%% Results
 

  






