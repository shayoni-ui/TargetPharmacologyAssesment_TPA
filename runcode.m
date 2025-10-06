%function runcode(m1)
% This code requires a SimBiology model as an input argument. To export a
% model from the SimBiology Model Builder, from the Export button in the
% Home Toolstrip tab select Export Model to MATLAB Workspace.

% Query object.
%c1 = sbioselect(m1, 'Type', 'compartment', 'Name', 'central');
m1 = sbiomodel('TNFamodel1');
c1 = m1.addcompartment('pd', 'Value', 1, 'Units', 'milliliter', ...
    'constant', 1);
% Add species to compartment.
s1 = addspecies(c1, 'species_1');

% Rename SimBiology component.
rename(s1, 'TNFa-IFX-TNRF1');



% Query object.
r1 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_16');

% Configure SimBiology component property.
r1.Reaction = 'null -> Inflammation';

% Add reaction to model.
r2 = addreaction(m1, '[TNFa-IFX] -> [TNFa-IFX-TNRF1]');

% Add kinetic law to reaction.
addkineticlaw(r2, 'MassAction');

% Add parameter to model.
p1 = addparameter(m1, 'kf_12');

% Configure SimBiology component property.
r2.KineticLaw.ParameterVariableNames = {'kf_12'};
r1.Reaction = '[TNFa-IFX-TNRF1] -> Inflammation';

% Query object.
p2 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_11');

% Rename SimBiology component.
rename(p2, 'kmax');

% Configure SimBiology component property.
p2.Units = '1/day';
p2.Value = 7.6;

% Query object.
p3 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_5');

% Configure SimBiology component property.
p3.Units = '1/day';
p3.Value = 1;
p3.Value = 0.042;

% Query object.
p4 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kT');

% Configure SimBiology component property.
p4.Value = 0.0420;

% Query object.
p5 = sbioselect(m1, 'Type', 'parameter', 'Name', 'ks');

% Configure SimBiology component property.
p5.Value = 4.7+e-8;
p5.Value = 4.07e-08;

% Query object.
p6 = sbioselect(m1, 'Type', 'parameter', 'Name', 'K');

% Configure SimBiology component property.

p6.Value = 0.0224;

% Query object.
p7 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kon');

% Configure SimBiology component property.
p7.Value = 0.49;

% Add reaction to model.
r3 = addreaction(m1, 'null -> null');

% Add kinetic law to reaction.
addkineticlaw(r3, 'MassAction');

% Add parameter to model.
p8 = addparameter(m1, 'kf_11');

% Configure SimBiology component property.
r3.KineticLaw.ParameterVariableNames = {'kf_11'};
r3.Reaction = 'Inflammation -> null';

% Query object.
r4 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_8');

% Delete SimBiology component.
delete(r4);

% Query object.
p9 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kr');

% Configure SimBiology component property.
p9.Constant = false;

% Delete SimBiology component.
delete(p9);

% Rename SimBiology component.
rename(p8, 'kr');

% Configure SimBiology component property.
p8.Value = 2.21;
p8.Units = '1/day';

% Query object.
p10 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_8');

% Rename SimBiology component.
rename(p10, 'kbasal');

% Configure SimBiology component property.
p10.Value = 0.0224;
p10.Units = '1/day';

% Query object.
p11 = sbioselect(m1, 'Type', 'parameter', 'Name', 'K');

% Configure SimBiology component property.
p11.Value = 2.21;

% Rename SimBiology component.
rename(p3, 'kT');

% Query object.
r5 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_6');

% Configure SimBiology component property.
r5.Reaction = '[TNF-a] + Inflammation -> Inflammation';
r5.Reaction = '[TNF-a] + [Non-inflammation] -> Inflammation';


% Delete SimBiology component.
delete(r1);

% Query object.
p12 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_10');

% Delete SimBiology component.
delete(p12);

% Configure SimBiology block property.
simbio.diagram.setBlock(s1, 'Position', [297, 234, 50, 15]);
simbio.diagram.setBlock(s1, 'Position', [273, 234, 74, 15]);
simbio.diagram.setBlock(s1, 'Position', [273, 229, 74, 20]);
simbio.diagram.setBlock(s1, 'FontSize', 7);
simbio.diagram.setBlock(s1, 'Position', [273, 229, 60, 20]);
simbio.diagram.setBlock(s1, 'Position', [273, 229, 80, 20]);
simbio.diagram.setBlock(s1, 'Position', [273, 229, 95, 20]);
simbio.diagram.setBlock(s1, 'Position', [273, 229, 95, 28]);

% Query object.
s2 = sbioselect(c1, 'Type', 'species', 'Name', 'tmTNFa-TNFR2');

% Configure SimBiology block property.
simbio.diagram.setBlock(s2, 'Position', [297, 82, 95, 19]);
simbio.diagram.setBlock(s2, 'Position', [297, 82, 95, 28]);
simbio.diagram.setBlock(s2, 'FontSize', 7);
simbio.diagram.setBlock(s2, 'TextLocation', 'center');
simbio.diagram.setBlock(s1, 'TextLocation', 'center');
simbio.diagram.setBlock(s1, 'Position', [267, 229, 67, 28]);
simbio.diagram.setBlock(s2, 'Position', [297, 82, 59, 29]);

% Query object.
s3 = sbioselect(c1, 'Type', 'species', 'Name', 'tmTNFa');

% Configure SimBiology block property.
simbio.diagram.setBlock(s3, 'Position', [509, 75, 49, 22]);
simbio.diagram.setBlock(s3, 'TextLocation', 'center');
simbio.diagram.setBlock(s3, 'FontSize', 8);
simbio.diagram.setBlock(s3, 'FontSize', 9);

% Configure SimBiology component property.
s3.Units = 'micromole';
s2.Units = 'micromole';
s1.Units = 'micromole';
c1.Units = 'milliliter';
s3.Units = 'micromole';
p5.Units = '1/day';
p6.Units = 'micromole/day';

% Query object.
s4 = sbioselect(c1, 'Type', 'species', 'Name', 'Inflammation');

% Rename SimBiology component.
rename(s4, 'Et');

% Configure SimBiology component property.
p10.Units = 'micromole/day';

% Configure SimBiology block property.
simbio.diagram.setBlock(c1, 'Shape', 'rounded rectangle');

% Configure SimBiology component property.
r5.ReactionRate = 'K*[TNF-a]*[Non-inflammation] ';
r5.Reaction = '[Non-inflammation] -> Et';
r5.Reaction = '[Non-inflammation] + [TNFa-IFX-TNRF1] -> Et';

% Query object.
s5 = sbioselect(c1, 'Type', 'species', 'Name', 'sTNFa-3TNFR1_1');

% Rename SimBiology component.
rename(s5, 'sTNFa-3TNFR1');

% Query object.
r6 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_17');

% Delete SimBiology component.
delete(r6);

% Configure SimBiology component property.
r5.Reaction = '[Non-inflammation] + [TNFa-IFX-TNRF1] + [sTNFa-3TNFR1] -> Et';

% Query object.
r7 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_14');

% Delete SimBiology component.
delete(r7);

% Configure SimBiology component property.
r5.Reaction = '[Non-inflammation] + [TNFa-IFX-TNRF1] + [sTNFa-3TNFR1] + [tmTNFa-TNFR2] -> Et';
p10.Units = '1/day';

% Add species to compartment.
s6 = addspecies(c1, 'species_1');

% Query object.
s7 = sbioselect(c1, 'Type', 'species', 'Name', 'IFX_con');

% Rename SimBiology component.
rename(s7, 'small_mol_drug');
rename(s6, 'CIFX');

% Configure SimBiology block property.
simbio.diagram.setBlock(s6, 'TextLocation', 'center');

% Query object.
s8 = sbioselect(c1, 'Type', 'species', 'Name', 'TNFa-IFX');

% Rename SimBiology component.
rename(s8, 'TNFa-smalldrug');
rename(s1, 'TNFa-Drug-TNRF1');
rename(s8, 'TNFa-Drug');

% Query object.
r8 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_5');

% Configure SimBiology component property.
r8.Reaction = 'null -> null';
r8.Reaction = '[TNFa-Drug-TNRF1] -> null';

% Query object.
r9 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_7');

% Delete SimBiology component.
delete(r9);

% Rename SimBiology component.
rename(s7, 'drug');
rename(s7, 'Drug');

% Configure SimBiology component property.
s4.Units = 'micromole';

% Query object.
s9 = sbioselect(c1, 'Type', 'species', 'Name', 'Non-inflammation');

% Configure SimBiology component property.
s9.Units = 'micromole';
p11.Units = '1/micromole/day';
p10.Units = 'micromole/day';

% Query object.
p13 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_3');

% Configure SimBiology component property.
p13.Units = '1/day';

% Query object.
r10 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_10');

% Configure SimBiology component property.
r10.Name = 'CL_sTNFa-Rec1';

% Query object.
p14 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_4');

% Configure SimBiology component property.
p14.Units = '1/day';

% Query object.
p15 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kr_1');

% Configure SimBiology component property.
p15.Units = '1/day';

% Query object.
r11 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_13');

% Configure SimBiology component property.
r11.Name = 'CL-mTNFa-rec2';

% Query object.
p16 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_6');

% Configure SimBiology component property.
p16.Units = '1/day';

% Query object.
r12 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_9');

% Configure SimBiology component property.
r12.Name = 'tmTNFa-receptor-complex';

% Query object.
p17 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_2');

% Configure SimBiology component property.
p17.Units = '1/day';
r3.Name = 'CL_Inflammation';

% Query object.
r13 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_15');

% Configure SimBiology component property.
r13.Name = 'Basal_Et_synthesis';
r2.Name = 'Drug_Target--ReceptorcOMPLEX';
r2.Name = 'Drug_Target--ReceptorComplex';
p1.Units = '1/day';
r2.Name = 'Drug_Target--Rec1Complex';
r8.Name = 'Cl_Drug_Target-Rec1Complex';
r2.Name = 'Drug_Target-Rec1Complex';

% Query object.
r14 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_4');

% Configure SimBiology component property.
r14.Name = 'synthesis_tmTNFa';
p5.Value = 4.07e-8;

% Query object.
p18 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf');

% Configure SimBiology component property.
p18.Value = 4.07e-8;
p18.Units = '1/day';

% Rename SimBiology component.
rename(p18, 'ks_tm');
rename(p5, 'ks_sTNF');
rename(p18, 'ks_tmTNF');

% Query object.
r15 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_11');

% Configure SimBiology component property.
r15.Name = 'sTNFa-Rec1-Complex';

% Rename SimBiology component.
rename(p16, 'CL_mTNF');
rename(p13, 'Cl-sTNF');
rename(p16, 'Cl_mTNF');
rename(p13, 'Cl_sTNF');

% Configure SimBiology block property.
simbio.diagram.setBlock(s2, 'Position', [159, 132, 78, 32]);
simbio.diagram.setBlock(s2, 'FontSize', 9);
simbio.diagram.setBlock(s1, 'Position', [163, 232, 76, 31]);
simbio.diagram.setBlock(s1, 'FontSize', 9);
simbio.diagram.setBlock(s1, 'FontSize', 8);
simbio.diagram.setBlock(s5, 'Position', [168, 345, 80, 28]);
simbio.diagram.setBlock(s5, 'FontSize', 9);
simbio.diagram.setBlock(s4, 'Position', [73, 444, 56, 19]);
simbio.diagram.setBlock(s7, 'Position', [422, 145, 45, 21]);

% Rename SimBiology component.
rename(p14, 'kon_sTNF');
rename(p15, 'koff_sTNF');

% Query object.
p19 = sbioselect(m1, 'Type', 'parameter', 'Name', 'ke');

% Rename SimBiology component.
rename(p19, 'Cl_drug');
rename(p3, 'Cl_TNF');

% Configure SimBiology component property.
p4.Value = 0.042;
p13.Value = 0.042;
p16.Value = 0.042;
p18.Units = 'micromole/day';
r5.Reaction = '[Non-inflammation] + [TNFa-Drug-TNRF1] + [sTNFa-3TNFR1] -> Et';
r5.Reaction = '[Non-inflammation] + [TNFa-Drug-TNRF1] + [sTNFa-3TNFR1] -> Et + [tmTNFa-TNFR2]';

% Delete SimBiology component.
delete(r3.KineticLaw);
delete(r2.KineticLaw);
delete(r15.KineticLaw);
delete(r11.KineticLaw);

% Query object.
r16 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_2');

% Delete SimBiology component.
delete(r16.KineticLaw);

% Query object.
r17 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_3');

% Delete SimBiology component.
delete(r17.KineticLaw);

% Query object.
r18 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_12');

% Delete SimBiology component.
delete(r18.KineticLaw);

% Query object.
r19 = sbioselect(m1, 'Type', 'reaction', 'Name', 'Reaction_1');

% Delete SimBiology component.
delete(r19.KineticLaw);
delete(r12.KineticLaw);
delete(r14.KineticLaw);
delete(r10.KineticLaw);
delete(r8.KineticLaw);

% Configure SimBiology component property.
r13.KineticLaw.KineticLawName = 'Unknown';

% Query object.
s10 = sbioselect(c1, 'Type', 'species', 'Name', 'TNF-a');

% Rename SimBiology component.
rename(s10, 'sTNF-a');
rename(s8, 'sTNFa-Drug');
rename(s1, 'sTNFa-Drug-TNRF1');
rename(s1, 'sTNFa-Drug-2TNRF1');
rename(s2, 'tmTNFa-3TNFR2');

% Add reaction to model.
r20 = addreaction(m1, 'CIFX -> tmTNFa');

% Add kinetic law to reaction.
addkineticlaw(r20, 'MassAction');

% Add parameter to model.
p20 = addparameter(m1, 'kf');

% Configure SimBiology component property.
r20.KineticLaw.ParameterVariableNames = {'kf'};

% Configure SimBiology block property.
simbio.diagram.setBlock(s6, 'FontSize', 10);

% Delete SimBiology component.
delete(r20);

% Query object.
p21 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_1');

% Delete SimBiology component.
delete(p21);

% Rename SimBiology component.
rename(p1, 'kcomplexRecp');

% Configure SimBiology component property.
r18.Name = 'Clearance sTNFa';

% Rename SimBiology component.
rename(p17, 'kf_mTNFRec');
rename(p17, 'k_mTNFRec');
rename(p13, 'Cl_sTNFRec');

% Query object.
cs = getconfigset(m1, 'default');

% Configure SimBiology component property.
cs.CompileOptions.UnitConversion = true;
cs.TimeUnits = 'hour';
cs.TimeUnits = 'days';
cs.StopTime = 60;
cs.SolverOptions.RelativeTolerance = 0.001;
cs.SolverOptions.AbsoluteTolerance = 0.000001;
cs.SolverOptions.AbsoluteTolerance = 0.000001;
cs.SolverOptions.AbsoluteTolerance = 0.000001;
cs.SolverOptions.AbsoluteTolerance = 1e-8;
cs.SolverOptions.RelativeTolerance = 0.001;
cs.SolverOptions.RelativeTolerance = 0.001;
cs.SolverOptions.RelativeTolerance = 0.001;
cs.SolverOptions.RelativeTolerance = 0.000001;
cs.SolverOptions.RelativeTolerance = 0.000001;
cs.SolverOptions.RelativeTolerance = 0.000001;
cs.SolverOptions.RelativeTolerance = 0.000001;
cs.SolverOptions.RelativeTolerance = 0.000001;
cs.SolverType = 'ode15s';

% Query object.
d1 = sbioselect(m1, 'Type', 'scheduledose', 'Name', 'IFX');

% Configure SimBiology component property.
d1.LagParameterName = 'dose_start';
d1.LagParameterName = '';
d1.Active = false;
cs.TimeUnits = 'day';

% Query object.
p22 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_7');

% Delete SimBiology component.
delete(p22);

% Query object.
p23 = sbioselect(m1, 'Type', 'parameter', 'Name', 'kf_9');

% Delete SimBiology component.
delete(p23);
delete(p20);
delete(p2);
delete(p6);
delete(s6);

% Configure SimBiology component property.
d1.Amount = 0;
d1.Amount = 1.4;
d1.Active = true;
d1.Active = false;
d1.Amount = 0;
r5.Reaction = '[Non-inflammation]  -> Et';
r5.Reaction = '[Non-inflammation] + [sTNFa-Drug-2TNRF1] + [sTNFa-3TNFR1] + [tmTNFa-3TNFR2] -> Et + [sTNFa-Drug-2TNRF1] + [sTNFa-3TNFR1] + [tmTNFa-3TNFR2]';
r5.Reaction = '[Non-inflammation] + [sTNFa-Drug-2TNRF1] + [sTNFa-3TNFR1] + [tmTNFa-3TNFR2] -> Et + [sTNFa-Drug-2TNRF1] + [sTNFa-3TNFR1] + [tmTNFa-3TNFR2]';

%end