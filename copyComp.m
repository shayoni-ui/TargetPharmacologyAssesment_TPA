function m = copyComp(m1,m2)


m  = copyobj(m1);
mm = copyobj(m2);

% Query object for all species
sp  = mm.species;
%save reaction ans species in variable to parent m for deleting at later
%stage
Msp2del = m.species;


%add species to the model of interest by contacatenating comp.species
for i=1:length(sp),spnm{i} = sp(i).Name; end 
spnmOrg = strcat(mm.Compartments.Name,'.',spnm);
spnm1 = cell(3,3);

for i=1:length(m.Compartments)

    spnm1(i,:)= strcat(m.Compartments(i).Name,'.',spnm);

end

% copy all species in m1
for k=1:length(m.Compartments)
    for j=1:length(sp)
        copyobj(sp(j), m.Compartments(k))

    end

end
% copy all  reaction in m1
rx = get(mm,'Reactions');
rx2 = cell(1,length(m.Compartments));

%( a loop to check if m2 is single comp,use spnm else spnmOrg)
if length(m2.Compartments)==1
    for i = 1:length(m.Compartments)
        
        rx2{i}= wordrep(rx.Reaction,spnm,spnm1(i,:));
        rx3(i) = addreaction(m,rx2{i});
        rx3(i).ReactionRate = wordrep(rx.ReactionRate,spnm,spnm1(i,:));
    end
else
    for i = 1:length(m.Compartments)
        
        rx2{i}= wordrep(rx.Reaction,spnmOrg,spnm1(i,:));
        rx3(i) = addreaction(m,rx2{i});
        rx3(i).ReactionRate = wordrep(rx.ReactionRate,spnmOrg,spnm1(i,:));
    
    end
end
%% %% part2
Msp = m1.species;
Mrx = sbioselect(m1,'Type','reaction','Where','product','contains',Msp,'or','Where','reactant','contains',Msp);
Mrx2del = sbioselect(m,'Type','reaction','Where','product','contains',Msp2del,'or','Where','reactant','contains',Msp2del);


for i=1:length(m1.Reactions),Mspnm{i} =Msp.Name;  end 
MspnmOrg= cell(length(m1.Reactions),length(m1.Reactions));

for i=1:length(m1.Reactions)
    MspnmOrg{1,i} = strcat(m1.Compartments(i).Name,'.',Mspnm{i});
    MspnmOrg{2,i} = strcat(m1.Compartments(i+1).Name,'.',Mspnm{i});
end 
Mspnm1 = cell(length(m1.Compartments)*2,length(m1.Reactions));
nospm2 =length(m2.species);
for  i=1:length(m1.Compartments) 
    for j=1:length(m1.Reactions)
        Mspnm1{i,j} = strcat(m1.Compartments(j).Name,'.',spnm{i});
        Mspnm1{i+nospm2,j} = strcat(m1.Compartments(j+1).Name,'.',spnm{i});
    end
end

rxnew = get(m1, 'Reactions');
%size = length(m1.Compartments)*length(rxnew.reaction);
rxnew1 = cell(1,6);
j=1
%for j=1:length(rxnew)
    for i=1:6
    %for i=1:(length(m1.Compartments)*3)
        rxnew1{i}= wordrep(rxnew(j).Reaction,MspnmOrg(j,:),Mspnm1(i,:));
        
        
        rx4(i) = addreaction(m,rxnew1{i});
        rx4(i).ReactionRate = wordrep(rxnew(j).ReactionRate,MspnmOrg(j,:),Mspnm1(i,:));

    end
   
%end

%% delete species and reaction from m1
%rmreactant(ans, 'all');
delete(Mrx2del);
delete(Msp2del)


