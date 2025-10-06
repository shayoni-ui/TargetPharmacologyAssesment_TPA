function m1 = createmTNFamodel(nva)
arguments
    nva.ks_tmTNFa = 200
    nva.kd_tmTNFa3TNFR2on = 1.7
    nva.kd_tmTNFa3TNFR2off = 51
    nva.kel_tmTNFa = 0.001
    nva.kel_tmTNFaR = 0.042
    nva.kd_2TNFR1_on = 0.1
    nva.kd_2TNFR1_off = 0.2
    nva.kd_3TNFR1_on = 0.2
    nva.kd_3TNFR1_off = 0.2
    nva.ksyn_TNFR2_trimer = 0.0001
    nva.kel_TNFR2_trimer = 0.001
    nva.ks_sTNFa = 0.1
    nva.kel_sTNFa = 2
    nva.kdrug_on = 110
    nva.kdrug_off = 0.0000055
    nva.kd_sTNFaDrug2R1on = 1.7
    nva.kd_sTNFaDrug2R1off = 51
    nva.kel_sTNFaDrug2R1 = 0.001
    nva.ksyn_TNFR1 = 0.01
    nva.kel_TNFR1 = 0.01
    nva.ksTNFa_on = 1.7
    nva.kel_Drug = 0.004
    nva.ksTNFa_off = 51
    nva.kel_sTNFa3R1 = 0.042
    nva.K = 7.6
    nva.kbasal = 0.0224
    nva.kel_Et = 2.21
    nva.ec50tnfr1trimer_stnfa = 0.17
    nva.EC50A2 = 0
    nva.ec50tnfr2trimer_tmtnfa = 0.17
    nva.emax_tnfr1trimer_stnfa = 21
    nva.EmaxA2 = 0
    nva.imax_tnfr2trimer_tmtnfa = 0.8
    nva.Inflammation = 1
    nva.k_deg_drug_stnfa = 0.1
    nva.exportFlag = false;
end

m1 = sbiomodel('TNFamodel');
pd = m1.addcompartment('pd', 'Value', 1, 'Units', 'liter', ...
    'constant', 1);
%add all species
%membrane bound TNFa and release of soluble TNFa and mTNFa to TNFR2
pd.addspecies('tmTNFa', 'Value', 43, 'Units', 'picomole/liter');
pd.addspecies('sTNFa', 'Value', 43, 'Units', 'picomole/liter');
pd.addspecies('tmTNFaTNFR2_trimer', 'Value', 0.43, 'Units', 'picomole/liter');
% Drug and soluble TNFa complex and diminished interaction with TNFR1 receptor
pd.addspecies('Drug', 'Value', 0, 'Units', 'picomole/liter');
pd.addspecies('sTNFaDrug', 'Value', 0, 'Units', 'picomole/liter');
pd.addspecies('sTNFaTNFR1dimer', 'Value', 0, 'Units', 'picomole/liter');
% sTNFa complex and  interaction with TNFR1 receptor
pd.addspecies('sTNFa_TNFR1trimer', 'Value', 0, 'Units', 'picomole/liter');

% Inflammation pathway
%pd.addspecies('NonInflammation', 'Value', 0, 'Units', 'micromole');
%pd.addspecies('Et', 'Value', 0, 'Units', 'item/hour');
% TNFR1
pd.addspecies('TNFR1', 'Value', 0.43, 'Units', 'picomole/liter');
pd.addspecies('TNFR1_dimer', 'Value', 0, 'Units', 'picomole/liter');
pd.addspecies('TNFR1_trimer', 'Value', 0, 'Units', 'picomole/liter');
pd.addspecies('TNFR2_trimer', 'Value', 0, 'Units', 'picomole/liter');

%add all parameters
%membrane bound TNFa and release of soluble TNFa and mTNFa to TNFR2
m1.addparameter('ks_tmTNFa', 'Value', nva.ks_tmTNFa, 'Units', ...
    'picomole/(liter*hour)', 'Constant', 1);
m1.addparameter('kd_tmTNFa3TNFR2on', 'Value', nva.kd_tmTNFa3TNFR2on, 'Units','liter/(picomole*hour)');
m1.addparameter('kd_tmTNFa3TNFR2off', 'Value', nva.kd_tmTNFa3TNFR2off, 'Units','1/hour');
m1.addparameter('kel_tmTNFa', 'Value', nva.kel_tmTNFa, 'Units', ...
    '1/hour', 'Constant', 1);
m1.addparameter('kel_tmTNFaR', 'Value', nva.kel_tmTNFaR, 'Units', ...
    '1/hour', 'Constant', 1);
% TNFR1
m1.addparameter('kd_2TNFR1_on', 'Value', nva.kd_2TNFR1_on, 'Units', ...
    'liter/(picomole*hour)', 'Constant', 1)
m1.addparameter('kd_2TNFR1_off', 'Value', nva.kd_2TNFR1_off, 'Units', ...
    '1/hour', 'Constant', 1)
m1.addparameter('kd_3TNFR1_on', 'Value', nva.kd_3TNFR1_on, 'Units', ...
    'liter/(picomole*hour)', 'Constant', 1)
m1.addparameter('kd_3TNFR1_off', 'Value', nva.kd_3TNFR1_off, 'Units', ...
    '1/hour', 'Constant', 1)
%TNFR2
m1.addparameter('ksyn_TNFR2_trimer', 'Value', nva.ksyn_TNFR2_trimer, 'Units', ...
    'picomole/(liter*hour)');
m1.addparameter('kel_TNFR2_trimer', 'Value', nva.kel_TNFR2_trimer, 'Units', ...
    '1/hour');
% Drug and soluble TNFa complex and diminished interaction with TNFR1 receptor
m1.addparameter('ks_sTNFa', 'Value', nva.ks_sTNFa, 'Units', ...
    '1/hour', 'Constant', 1);
m1.addparameter('kel_sTNFa', 'Value', nva.kel_sTNFa, 'Units', ...
    '1/hour', 'Constant', 1);
m1.addparameter('kdrug_on', 'Value', nva.kdrug_on, 'Units', ...
    'liter/(picomole*hour)', 'Constant', 1);
m1.addparameter('kdrug_off', 'Value', nva.kdrug_off, 'Units', ...
    '1/hour', 'Constant', 1);
m1.addparameter('kd_sTNFaDrug2R1on', 'Value', nva.kd_sTNFaDrug2R1on, 'Units', ...
    'liter/(picomole*hour)');
m1.addparameter('kd_sTNFaDrug2R1off', 'Value', nva.kd_sTNFaDrug2R1off, 'Units', ...
    '1/hour');
m1.addparameter('kel_sTNFaDrug2R1', 'Value', nva.kel_sTNFaDrug2R1, 'Units', ...
    '1/hour');
m1.addparameter('ksyn_TNFR1', 'Value', nva.ksyn_TNFR1, 'Units', ...
    'picomole/(liter*hour)');
m1.addparameter('kel_TNFR1', 'Value', nva.kel_TNFR1, 'Units', ...
    '1/hour');



% sTNFa complex and  interaction with TNFR1 receptor
m1.addparameter('ksTNFa_on', 'Value', nva.ksTNFa_on, 'Units', ...
    'liter/(picomole*hour)', 'Constant', 1);
m1.addparameter('kel_Drug', 'Value', nva.kel_Drug, 'Units', ...
    '1/hour', 'Constant', 1);
m1.addparameter('ksTNFa_off', 'Value', nva.ksTNFa_off, 'Units', ...
    '1/hour', 'Constant', 1);
m1.addparameter('kel_sTNFa3R1', 'Value', nva.kel_sTNFa3R1, 'Units','1/hour');
m1.addparameter('k_deg_drug_stnfa', 'Value', nva.k_deg_drug_stnfa, 'Units','1/hour');

% Inflammation pathway
m1.addparameter('K', 'Value', nva.K, 'Units', ...
    'liter/(picomole*hour)', 'Constant', 1);
m1.addparameter('kbasal', 'Value', nva.kbasal, 'Units', ...
    'item/hour', 'Constant', 1);


%add reactions
%sTNFa and mTNFa
m1.addreaction('null -> tmTNFa ', 'ReactionRate', 'ks_tmTNFa',...
    'Name', 'tmTNFa_synthesis');
m1.addreaction('tmTNFa -> null ', 'ReactionRate', 'kel_tmTNFa*tmTNFa',...
    'Name', 'tmTNFa_clearance');
m1.addreaction('tmTNFa -> sTNFa ', 'ReactionRate', 'ks_sTNFa*tmTNFa',...
    'Name', 'sTNFa_synthesis');
m1.addreaction('sTNFa -> null  ', 'ReactionRate', 'kel_sTNFa*sTNFa',...
    'Name', 'sTNFa_clearance');

%membrane bound TNFa interaction with TNFR2 
m1.addreaction('tmTNFa + TNFR2_trimer <-> tmTNFaTNFR2_trimer ', 'ReactionRate', '(kd_tmTNFa3TNFR2on*tmTNFa*TNFR2_trimer)-(kd_tmTNFa3TNFR2off*tmTNFaTNFR2_trimer)',...
    'Name', 'mTNFa_3TNFR2_binding');
m1.addreaction('tmTNFaTNFR2_trimer -> null ', 'ReactionRate', 'kel_tmTNFaR*tmTNFaTNFR2_trimer',...
    'Name', 'mTNFa_3TNFR2_clearance');

%TNFR1 dimerization to trimerization for binding to native ligand
m1.addreaction('null -> TNFR1 ', 'ReactionRate', 'ksyn_TNFR1',...
    'Name', 'TNFR1_Synthesis');
m1.addreaction('TNFR1 + TNFR1 <-> TNFR1_dimer ', 'ReactionRate', 'kd_2TNFR1_on*TNFR1*TNFR1-kd_2TNFR1_off*TNFR1_dimer',...
    'Name', 'TNFR1_dimerization');
m1.addreaction('TNFR1_dimer + TNFR1 <-> TNFR1_trimer  ', 'ReactionRate', 'kd_3TNFR1_on*TNFR1_dimer*TNFR1-kd_3TNFR1_off*TNFR1_trimer','Name', 'TNFR1_trimerization');
m1.addreaction('TNFR1 -> null ', 'ReactionRate', 'kel_TNFR1*TNFR1',...
    'Name', 'TNFR1_clearance');
%TNFR2 SYN AND DEGRADATION
m1.addreaction('null -> TNFR2_trimer ', 'ReactionRate', 'ksyn_TNFR2_trimer',...
    'Name', 'TNFR2trimer_Synthesis');
m1.addreaction('TNFR2_trimer -> null ', 'ReactionRate', 'kel_TNFR2_trimer*TNFR1',...
    'Name', 'TNFR2trimer_clearance');
%TNFa and drug interaction
m1.addreaction('sTNFa + Drug <-> sTNFaDrug ', 'ReactionRate', 'kdrug_on*sTNFa*Drug-kdrug_off*sTNFaDrug',...
    'Name', 'sTNFa_Drug_binding');
m1.addreaction('sTNFaDrug + TNFR1_dimer <-> sTNFaTNFR1dimer ', 'ReactionRate', 'kd_sTNFaDrug2R1on*sTNFaDrug*TNFR1_dimer-kd_sTNFaDrug2R1off*sTNFaTNFR1dimer',...
    'Name', 'sTNFa_Drug_receptor_binding');
m1.addreaction('sTNFaDrug -> null ', 'ReactionRate', 'k_deg_drug_stnfa*sTNFaDrug',...
    'Name', 'sTNFaDrug_clearance');
m1.addreaction('sTNFaTNFR1dimer -> null ', 'ReactionRate', 'kel_sTNFaDrug2R1*sTNFaTNFR1dimer',...
    'Name', 'sTNFa_Drug_2TNFR1_clearance');
m1.addreaction('Drug -> null ', 'ReactionRate', '[kel_Drug]*Drug',...
    'Name', 'Drug_clearance');

%sTNFa native binding to its receptor to activate inflammation pathway
m1.addreaction('sTNFa + TNFR1_trimer <-> sTNFa_TNFR1trimer ', 'ReactionRate', 'ksTNFa_on*sTNFa*TNFR1_trimer-ksTNFa_off*sTNFa_TNFR1trimer',...
    'Name', 'sTNFa_receptor_binding');
m1.addreaction('sTNFa_TNFR1trimer -> null ', 'ReactionRate', 'kel_sTNFa3R1*sTNFa_TNFR1trimer',...
    'Name', 'sTNFa-3TNFR1_clearance');

%parameters for modifiers
m1.addparameter('ec50tnfr1trimer_stnfa', 'Value', 0.033, 'Units', 'picomole/liter');
m1.addparameter('EC50A2', 'Value', 0.026, 'Units', 'picomole/liter');
m1.addparameter('ec50tnfr2trimer_tmtnfa', 'Value', 0.01, 'Units', 'picomole/liter');
m1.addparameter('emax_tnfr1trimer_stnfa', 'Value', nva.kbasal, 'Units', 'dimensionless');
m1.addparameter('EmaxA2', 'Value', nva.K, 'Units', 'dimensionless');
m1.addparameter('imax_tnfr2trimer_tmtnfa', 'Value', 0.5*7.6 , 'Units', 'dimensionless');
m1.addparameter('Inflammation', 'Value', 1 , 'Units', 'item/hour','Constant',false);

%reaction rate for modifiers
m1.addreaction('sTNFaTNFR1dimer + sTNFa_TNFR1trimer + tmTNFaTNFR2_trimer -> Et + sTNFaTNFR1dimer + sTNFa_TNFR1trimer + tmTNFaTNFR2_trimer ',...
    'ReactionRate', 'kbasal *((1+ (EmaxA2 * (sTNFa_TNFR1trimer/EC50A2 )))*(1+ (ImaxI * (tmTNFaTNFR2_trimer/IC50I ))))/((1+  (sTNFa_TNFR1trimer/EC50A2 ))*(1+ (tmTNFaTNFR2_trimer/IC50I )))',...
    'Name', 'inflammation pathway');
m1.addreaction('Et -> null', 'ReactionRate', 'kel_Et*Et',...
    'Name', 'Inflammation clearance');
%rule
inflammation = addrule(m1, 'Inflammation = kbasal*(1+emax_tnfr1trimer_stnfa*sTNFa_TNFR1trimer/ec50tnfr1trimer_stnfa)/(1+sTNFa_TNFR1trimer/ec50tnfr1trimer_stnfa)*(1+imax_tnfr2trimer_tmtnfa*tmTNFaTNFR2_trimer/ec50tnfr2trimer_tmtnfa)/(1+tmTNFaTNFR2_trimer/ec50tnfr2trimer_tmtnfa)');
set(inflammation, 'RuleType', 'repeatedAssignment');

% Query object.
cs = getconfigset(m1, 'default');

% Configure simulation property.
cs.CompileOptions.UnitConversion = true;
set(cs,'StopTime',24*365*1);
set(cs,'TimeUnits','hour');
cs.SolverOptions.AbsoluteTolerance = 1e-8;
cs.SolverOptions.RelativeTolerance = 0.000001;
cs.SolverType = 'ode15s';

% Dosing
d1 = adddose(m1, 'Drugsmall', 'repeat');
%d1 = sbiodose('Drugsmall', 'repeat');
%d1 = sbioselect(m1, 'Type', 'scheduledose', 'Name', 'Drug');
d1.TargetName = 'pd.Drug';
% Configure SimBiology component property.
%d1.LagParameterName = 'dose_start';
% Configure SimBiology dose property.
%d1.AmountUnits = 'micromole';
d1.Amount = 0;
d1.TimeUnits  = 'hour';
d1.AmountUnits = 'micromole';
d1.Interval = 24*7;
d1.Repeat = 365;
d1.Active = false;

verify(m1);

if nva.exportFlag
    mexp = export(m1); accelerate(mexp);
end

end