title1
"Plot illustrating the negative correlation between FG_PCT and WINGSPAN"
;
footnote1
"The scatterplot shows a slight decrease in FG_PCT as WINGSPAN increases."
;

proc sgplot data=masterfile;
    scatter
        x=FG_PCT
        y=wingspan
    ;
run;

title;
footnote;
