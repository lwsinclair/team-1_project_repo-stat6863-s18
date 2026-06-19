title1 justify=left
'Table of the regression model and several plots corresponding to it'
;
footnote1 justify=left
"Looking at the model, we can see that the p-value for the model is very small, indicating that there is a corrleation."
;

proc reg data=masterfile;
	model REB = HEIGHT_SHOES WEIGHT;
run;

title;
footnote;
