title1 justify=left
'Question: Who are the NBA players that averaged the most assists during the 2014-15 and 2015-2015 season?'
;
title3 justify=left
'Table showing the top leaders in average assists over the 2014-15 and 2015-16 NBA seasons.'
;
footnote1 justify=left
"We can see that Chris Paul, John Wall, and Rajon Rondo averaged the most assists during the two specified NBA seasons."
;

proc sql outobs=10;
	select
		 Player
		,avg(AST) as Average_Assists
	from
		masterfile
	group by
		Player
	order by
		Average_Assists desc
	;
quit;

title;
footnote;
