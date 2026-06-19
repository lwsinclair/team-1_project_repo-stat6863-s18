title1 justify=left
'Question: How do the NBA players overall shooting percentage for the 2014-15 season compare with the players with the overall shooting percentages for the 2015-16 season?'
;
title3 justify=left
'Table displaying the top ten NBA players with the highest shooting performance during the 2014-15 and 2015-16 NBA season'
;
footnote1 justify=left
"We can see from the table that five of the six highest shooting players from the two seasons are from the 2014-15 season, followed by four shooting performances from the 2015-16 season.  It shows that the top performers in this category declined between the two seasons."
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

proc report data=FG_PCT_COMPARE(obs=10);
	columns
		Player
		Year
		FG_PCT
	;
	define Year / 'Year';
	define FG_PCT / 'Field Goal Percentage';
run;

title;
footnote;
