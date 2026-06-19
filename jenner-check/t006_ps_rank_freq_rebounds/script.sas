title1 justify=left
"Research Question: Are offense rebounds more important to teams than defense rebounds in 2015?"
;
footnote2 justify=left
"We can see the greatest variability in the top 2nd quartile of offensive rebounds."
;

proc rank
        groups=4
		data=masterfile
		out=masterfile_rank1
    ;
    var REB DREB;
	ranks REB_rank DREB_rank;
run;

proc freq data=masterfile_rank1;
	table
		REB_rank
		DREB_rank
	;
	where
		year = '2015'
	;
run;

title;
footnote;
