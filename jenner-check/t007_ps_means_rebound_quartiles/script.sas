title1 justify=left
"Research Question: Are offense rebounds more important to teams than defense rebounds in 2015?"
;
footnote3 justify=left
"Based on the rank chart, we can see that players in the highest offensive rebound quartile have higher number of defensive rebounds. Thus, ranking offensive rebound more important than defensive rebounds."
;

proc rank
        groups=4
		data=masterfile
		out=masterfile_rank1
    ;
    var REB DREB;
	ranks REB_rank DREB_rank;
run;

proc means min q1 median q3 max data=masterfile_rank1;
	class REB_rank DREB_rank;
	var REB DREB;
	where
		year = '2015'
	;
run;

title;
footnote;
