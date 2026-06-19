title1 justify=left
"Question: Which kind of guard scores more 3 pointers, SG or PG?"
;
footnote1 justify=left
"Between pure Point Guard (PG) and Shooting Guard (SG) positions, Point Guards score more 3 pointers on average."
;

proc sort
        data=masterfile
        out=masterfile_sorted
    ;
    by
        descending POS
        _3PM
    ;
    where
        POS = "SG"
        or
        POS = "PG"
    ;
run;

proc report data=masterfile_sorted (keep=POS _3PM);
    columns POS _3PM;
    DEFINE POS/group 'Position';
    DEFINE _3PM/mean format=5.2 'Average 3 Points Made' width=8;
run;

title;
footnote;
