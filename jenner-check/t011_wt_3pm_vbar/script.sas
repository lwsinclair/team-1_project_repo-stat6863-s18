title1 justify=left
"Question: Which kind of guard scores more 3 pointers, SG or PG?"
;
footnote2 justify=left
"When you get hybrid players that play multiple positions, this conclusion changes. There are players who can play multiple positions and score plenty of 3 pointers."
;

proc sgplot data=work.masterfile;
  vbar POS / response=_3PM stat=mean;
run;

title;
footnote;
