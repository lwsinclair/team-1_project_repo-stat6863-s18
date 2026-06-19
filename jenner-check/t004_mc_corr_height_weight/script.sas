title1 justify=left
'Question: What is a larger factor for NBA players grabbing the most rebounds:  Height or Weight?'
;
title3 justify=left
'Table which includes overall mean for NBA player HEIGHT_SHOES and WEIGHT'
;
footnote2 justify=left
"We can see in the correlation table that the p-values for both Height in Shoes and Weight are each about .617, meaning there is litle difference between the two categories in terms of rebounding."
;

proc corr data=masterfile;
	var
		HEIGHT_SHOES
		WEIGHT
	;
	where
		not(missing(HEIGHT_SHOES))
		and
		not(missing(WEIGHT))
	;
run;

title;
footnote;
