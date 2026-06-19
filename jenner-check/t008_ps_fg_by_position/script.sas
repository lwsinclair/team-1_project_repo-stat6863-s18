title1 justify=left
"Research Question: Which position is the most important for higher points made in 2014?"
;
footnote1 justify=left
"On average in 2014, positions center (C), power forward (PF), and it's different combinations, have the highest average points per game percentage."
;

proc sql outobs=10;
    select
	     player
		,year
		,pos
		,AVG(FG_PCT) as avg_player_FG
	from
	    masterfile
	group by
         1
		,2
		,3
	;
quit;

title;
footnote;
