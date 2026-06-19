title1 justify=left
'Plot illustrating the NBA players with the beast Field Goal Percentage during the 2014-15 and 2015-16 season'
;
footnote1 justify=left
"The plot shows that Dwight Howard, and to a lesser extent Marcin Gortat, by far has the best shooting percentage from the two seasons based on players who averaged more than 10 shots per game.  The following 8 players in the top ten list are closely bunched together."
;

proc sort
		data=masterfile
		out=FG_PCT_COMPARE
	;
	by
		descending FG_PCT
	;
	where
		FGA > 10
	;
run;

proc sgplot data=FG_PCT_COMPARE(obs=10);
	vbar Player / response=FG_PCT;
	yaxis ranges=(50-60);
run;

title;
footnote;
