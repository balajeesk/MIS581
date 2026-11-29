/* Simulated stand-in for WORK.Orders (60 rows), same variable names as MIS543-Week7d.sas */
data work.Orders;
  call streaminit(581);
  do Order_ID = 1 to 60;
    Net_Sale = 40 + 0.5*Order_ID + 15*rand('normal');
    output;
  end;
run;

title "Before: alpha=0.95 (as in MIS543-Week7d.sas)";
proc reg data=work.Orders alpha=0.95;
  model Net_Sale=Order_ID / clb;
run;
quit;

title "After: alpha=0.05";
proc reg data=work.Orders alpha=0.05;
  model Net_Sale=Order_ID / clb;
run;
quit;
