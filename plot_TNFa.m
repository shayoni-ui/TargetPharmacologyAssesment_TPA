
[success, variant_out, model_out, exitInfo]= sbiosteadystate(ans)
m = model_out;
cs = m.getconfigset;
cs.SolverOptions.AbsoluteTolerance = 1e-10;
cs.SolverOptions.RelativeTolerance = 1e-6;

d = m.getdose;
d.Active = true;
d.Amount = 5e12;
d.TimeUnits  = 'hour';
d.AmountUnits = 'micromole';
d.Interval = 24*7;
d.Repeat = 365;


R = sbiosimulate(m,cs,d);
s= m.Species;
%sbioplot(R);

figure(gcf);
tl=tiledlayout("flow",'TileSpacing','compact','Padding','compact');
% Add layout title
title(tl,'TNFa plots');
for i=1:length(s)

    nexttile;
    [t,x]=selectbyname(R,s(i).Name); plot(t,x,t,x(1)+0*t);
    title(s(i).Name);xlabel('Time(hours)');
    ylabel('Conc-pmole');

end

    nexttile;
    [t,x]=selectbyname(R,'Inflammation'); plot(t,x,t,x(1)+0*t);
    title('Inflammation');xlabel('Time(hours)');
    ylabel('Conc-pmole');