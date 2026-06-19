options obs=100;

* --- Self-contained data preparation ----------------------------------------
  The team analysis scripts %include a prep that pulls 3 project CSVs over the
  wire (PROC HTTP + PROC IMPORT) and builds masterfile. Here the same 3 sources
  are inlined as DATALINES (a 55-player overlapping sample of the project data,
  narrowed to the columns the analyses use) and masterfile is rebuilt with the
  team own SQL: 2014 totals divided to per-game, OUTER UNION CORR with 2015,
  left joined to the combine anthropometrics, de-duplicated by Player and year.
  ---------------------------------------------------------------------------;

data players_stats_data_raw;
    length Name $40;
    infile datalines dlm='|' dsd truncover;
    input Name $ Games_Played FG_PCT FGA _3PM _3PA MIN AST REB DREB STL BLK;
    datalines;
Aaron Gordon|47|44.7|208|13|48|797|33|169|123|21|22
Adreian Payne|32|41.4|220|1|9|740|30|162|114|19|9
Al-Farouq Aminu|74|41.2|357|34|124|1366|59|342|228|70|62
Alec Burks|27|40.3|300|26|68|899|82|114|95|17|5
Alex Len|69|50.7|353|1|3|1518|32|454|312|34|105
Allen Crabbe|51|41.2|153|30|85|683|39|73|66|19|15
Andre Drummond|82|51.4|961|0|2|2502|55|1104|667|73|153
Andre Roberson|67|45.8|201|21|85|1286|70|255|195|53|29
Andrew Nicholson|40|43.7|190|13|41|492|22|82|65|6|12
Anthony Davis|68|53.5|1199|1|12|2455|149|696|523|100|200
Archie Goodwin|41|39.3|201|12|41|535|44|74|47|18|9
Austin Rivers|76|40.9|496|39|131|1563|155|152|125|48|14
Avery Bradley|77|42.8|1013|124|352|2428|135|241|195|82|15
Ben McLemore|82|43.7|831|140|391|2670|140|241|210|77|19
Bradley Beal|63|42.7|851|106|259|2107|194|241|184|76|18
Brandon Knight|63|42.2|888|125|321|2035|330|244|216|90|10
Cameron Bairstow|18|21.4|14|0|0|64|1|8|2|2|1
Chandler Parsons|66|46.2|829|132|347|2186|161|323|259|69|19
Cleanthony Early|39|35.5|214|22|84|647|36|97|75|24|12
Cole Aldrich|61|47.8|301|0|0|976|75|338|237|37|65
Cory Jefferson|50|44.9|167|2|15|531|16|145|98|10|21
Cory Joseph|79|50.4|411|16|44|1444|188|192|148|46|17
Damian Lillard|82|43.4|1360|196|572|2925|507|378|329|97|21
DeMarcus Cousins|59|46.7|1066|2|8|2013|210|747|562|90|103
Dennis Schroder|77|42.7|665|52|148|1516|317|164|135|49|4
Derrick Favors|74|52.5|918|1|6|2280|112|607|411|60|123
Devyn Marble|16|31.8|44|4|22|208|17|31|26|9|2
Dewayne Dedmon|59|56.2|162|0|1|845|9|295|177|16|50
Doug McDermott|36|40.2|107|13|41|321|6|43|37|4|1
Draymond Green|79|44.3|765|111|329|2490|291|647|533|123|99
Dwight Powell|29|46.3|67|3|11|236|9|50|32|9|6
E'Twaun Moore|56|44.6|139|13|38|504|33|46|34|20|6
Ed Davis|79|60.1|469|0|0|1840|94|600|370|49|98
Elfrid Payton|82|42.5|708|11|42|2489|533|349|242|142|20
Enes Kanter|75|51.9|928|16|45|2136|55|671|394|36|29
Eric Bledsoe|81|44.7|1046|88|272|2800|493|423|351|127|45
Erick Green|43|37.7|162|14|47|410|39|31|24|12|0
Festus Ezeli|46|54.7|139|0|0|504|9|155|95|7|42
Gary Harris|55|30.4|217|21|103|719|29|64|43|39|7
Gordon Hayward|76|44.5|1087|120|330|2618|313|373|319|108|30
Gorgui Dieng|73|50.6|512|1|6|2193|146|609|386|71|126
Greg Monroe|69|49.6|853|0|0|2137|142|704|475|78|34
Harrison Barnes|82|48.2|656|87|215|2318|116|453|336|61|19
Henry Sims|73|47.4|502|4|22|1399|79|359|238|39|30
Iman Shumpert|62|41|471|67|196|1545|135|224|169|81|16
Isaiah Canaan|47|38.6|378|91|246|938|98|87|69|29|3
JaMychal Green|24|57.4|47|0|6|164|4|45|26|5|5
Jae Crowder|82|42|545|61|208|1647|94|293|221|72|25
Jared Cunningham|19|36.4|33|4|13|89|10|9|8|3|0
Jarnell Stokes|19|56.8|37|0|0|126|4|34|18|5|5
Jerami Grant|65|35.2|352|49|156|1377|79|198|149|40|68
Jeremy Lamb|47|41.6|250|38|111|633|44|107|99|21|6
Jimmy Butler|65|46.2|912|73|193|2513|212|379|265|114|36
Joe Harris|51|40|120|31|84|493|26|41|34|7|2
John Henson|67|56.6|346|0|0|1228|59|312|188|28|135
;
run;

data players_stats_data_raw_1516;
    length Player $40;
    infile datalines dlm='|' dsd truncover;
    input Player $ Games_Played FG_PCT FGA _3PM _3PA MIN AST REB DREB STL BLK;
    datalines;
Aaron Gordon|78|0.473|7.4|0.5|1.8|23.9|1.6|6.5|4.5|0.8|0.7
Adreian Payne|52|0.366|2.8|0.2|0.6|9.3|0.6|2.1|1.8|0.3|0.2
Al-Farouq Aminu|82|0.416|8.8|1.5|4.3|28.5|1.7|6.1|4.9|0.9|0.6
Alec Burks|31|0.41|10.8|1|2.5|25.7|2|3.5|3|0.6|0.1
Alex Len|78|0.423|8|0|0.1|23.3|1.2|7.6|5.3|0.5|0.8
Allen Crabbe|81|0.459|8.4|1.4|3.5|26|1.2|2.7|2.3|0.8|0.2
Andre Drummond|81|0.521|13.1|0|0.1|32.9|0.8|14.8|9.9|1.5|1.4
Andre Roberson|70|0.496|3.9|0.5|1.5|22.2|0.7|3.6|2.5|0.8|0.6
Andrew Nicholson|56|0.471|5.5|0.7|2|14.7|0.4|3.6|3|0.2|0.4
Anthony Davis|61|0.493|18.6|0.6|1.8|35.5|1.9|10.3|8.1|1.3|2
Archie Goodwin|57|0.417|7.4|0.4|1.7|19.5|2.1|2.5|2|0.5|0.2
Austin Rivers|67|0.438|7.7|0.9|2.8|21.9|1.5|1.9|1.6|0.7|0.1
Avery Bradley|76|0.447|13.4|1.9|5.4|33.4|2.1|2.9|2.3|1.5|0.3
Ben McLemore|68|0.429|6.7|1|2.7|21.2|1.2|2.2|1.7|0.8|0.1
Bradley Beal|55|0.449|14.5|1.9|4.9|31.1|2.9|3.4|2.7|1|0.2
Brandon Knight|52|0.415|17.2|2.3|6.8|36|5.1|3.9|3.2|1.2|0.4
Cameron Bairstow|18|0.325|2.2|0.1|0.3|5.7|0.3|1.6|1.3|0.1|0.2
Chandler Parsons|61|0.492|10.7|1.7|4.1|29.5|2.8|4.7|4.2|0.8|0.3
Cleanthony Early|17|0.3|2.4|0.2|0.9|9.1|0.4|1.5|1.3|0.1|0.2
Cole Aldrich|60|0.596|3.8|0|0|13.3|0.8|4.8|3.4|0.8|1.1
Cory Jefferson|8|0.409|2.8|0|0.1|6.3|0|2|1.3|0|0.1
Cory Joseph|80|0.439|7.3|0.4|1.4|25.6|3.1|2.6|2.1|0.8|0.3
Damian Lillard|75|0.419|19.7|3.1|8.1|35.7|6.8|4|3.4|0.9|0.4
DeMarcus Cousins|65|0.451|20.5|1.1|3.2|34.6|3.3|11.5|9.1|1.6|1.4
Dennis Schroder|80|0.421|9.8|1|3|20.3|4.4|2.6|2.2|0.9|0.1
Derrick Favors|62|0.515|13.1|0|0.1|32|1.5|8.1|5.4|1.2|1.5
Devyn Marble|28|0.296|2.5|0.3|1.1|8.9|0.4|1.4|1.1|0.5|0
Dewayne Dedmon|58|0.559|3.1|0|0|12.2|0.2|3.9|2.8|0.4|0.8
Doug McDermott|81|0.452|8|1.4|3.2|23|0.7|2.4|2|0.2|0.1
Draymond Green|81|0.49|10.1|1.2|3.2|34.7|7.4|9.5|7.8|1.5|1.4
Dwight Powell|69|0.493|4.3|0|0.2|14.4|0.6|4|2.7|0.5|0.3
E'Twaun Moore|59|0.481|6.6|0.8|1.8|21.4|1.7|2.3|1.9|0.6|0.3
Ed Davis|81|0.611|4.2|0|0|20.8|1.1|7.4|4.6|0.7|0.9
Elfrid Payton|73|0.436|10|0.4|1.3|29.4|6.4|3.6|2.5|1.2|0.3
Enes Kanter|82|0.576|8.8|0.1|0.3|21|0.4|8.1|5.1|0.3|0.4
Eric Bledsoe|31|0.453|15.9|1.5|4.2|34.2|6.1|4|3.5|2|0.6
Erick Green|9|0.385|1.4|0.1|0.6|4.7|0.3|0.7|0.3|0.1|0
Festus Ezeli|46|0.548|5|0|0|16.7|0.7|5.6|3.6|0.4|1.1
Gary Harris|76|0.469|10.1|1.4|3.9|32.1|1.9|2.9|2.2|1.3|0.2
Gordon Hayward|80|0.433|15|1.8|5.1|36.2|3.7|5|4.2|1.2|0.3
Gorgui Dieng|82|0.532|7.1|0.1|0.2|27.1|1.7|7.1|5.2|1.1|1.2
Greg Monroe|79|0.522|11.9|0|0|29.3|2.3|8.8|6.1|0.9|0.8
Harrison Barnes|66|0.466|9.6|1.2|3.2|30.9|1.8|4.9|3.8|0.6|0.2
Henry Sims|14|0.429|5.5|0|0|18.8|0.6|5.1|3.6|0.6|1
Iman Shumpert|54|0.374|5.6|0.8|2.7|24.4|1.7|3.8|3.2|1|0.4
Isaiah Canaan|77|0.36|9.4|2.3|6.3|25.5|1.8|2.3|2|0.7|0.2
JaMychal Green|78|0.465|6.3|0.2|0.6|18.5|0.9|4.8|3|0.6|0.4
Jae Crowder|73|0.443|11.1|1.7|5|31.6|1.8|5.1|4.2|1.7|0.5
Jared Cunningham|44|0.343|2.4|0.3|0.9|9.3|0.5|0.9|0.8|0.3|0
Jarnell Stokes|7|0.6|0.7|0|0|2.6|0.1|0.6|0.4|0.1|0
Jerami Grant|77|0.419|7.8|0.5|1.9|26.8|1.8|4.7|3.4|0.7|1.6
Jeremy Lamb|66|0.451|7.7|0.8|2.7|18.6|1.2|3.8|3.2|0.6|0.5
Jimmy Butler|67|0.454|15.4|1|3.1|36.9|4.8|5.3|4.2|1.6|0.6
Joe Harris|5|0.25|0.8|0.2|0.8|3|0.4|0.6|0.6|0|0
John Henson|57|0.564|5.1|0|0|16.8|0.9|3.9|2.4|0.3|1.9
;
run;

data player_anthro;
    length PLAYER $40 POS $6;
    infile datalines dlm='|' dsd truncover;
    input PLAYER $ YEAR POS $ BODY_FAT HAND_LENGTH HAND_WIDTH HEIGHT HEIGHT_SHOES STAND_REACH WEIGHT WINGSPAN;
    datalines;
Aaron Gordon|2014|PF|5.05|8.75|10.5|162|177|204|220.1|213
Adreian Payne|2014|PF|7.55|9.25|9.5|180|189|120|238.5|132
Al-Farouq Aminu|2010|SF|8.20|9.5|9.5|159|174|114|216|123
Alec Burks|2011|SG|5.10|9|8.25|132|144|186|192.6|192
Alex Len|2013|C|6.40|9|10.75|0|0|0|0|126
Allen Crabbe|2013|SG|4.65|8.25|8.5|135|147|186|197.4|207
Andre Drummond|2012|C|7.50|9.5|9.5|189|213|126|278.6|159
Andre Roberson|2013|PF-SF|7.05|8.75|9.5|147|156|198|205.8|204
Andrew Nicholson|2012|PF|7.60|10|10.75|174|186|228|234|132
Anthony Davis|2012|PF-C|7.90|9|8.5|183|198|108|221.8|150
Archie Goodwin|2013|SG|4.55|8.5|9|117|135|168|189|186
Austin Rivers|2012|SG-PG|6.20|8.5|10|114|132|102|202.8|159
Avery Bradley|2010|SG-PG|4.00|8.25|9.5|96|111|126|180.4|159
Ben McLemore|2013|SG|5.00|8.75|9.5|114|129|150|189.2|165
Bradley Beal|2012|SG|6.00|8.5|9|111|129|144|201.8|168
Brandon Knight|2011|PG|4.20|8.25|9.5|90|111|126|176.8|153
Cameron Bairstow|2014|PF|8.70|8.75|9|177|189|228|252.4|93
Chandler Parsons|2011|SF|7.00|8.25|10|177|189|198|221.2|186
Cleanthony Early|2014|SF|4.45|8.5|9|144|159|162|209.4|201
Cole Aldrich|2010|C|8.50|9|9.25|180|207|150|236|141
Cory Jefferson|2014|PF|5.25|8.75|9.75|165|180|204|218.4|90
Cory Joseph|2011|PG|9.70|8.5|10.5|96|111|132|186.2|138
Damian Lillard|2012|PG|5.90|8.75|9.75|93|105|222|188.8|165
DeMarcus Cousins|2010|C|16.40|9.25|10|186|201|168|291.8|153
Dennis Schroder|2013|PG|4.10|8.75|10.5|84|96|120|164.8|165
Derrick Favors|2010|PF|6.50|8.75|9.25|177|195|132|245.2|132
Devyn Marble|2014|SG|6.90|8.25|8.5|132|150|168|192.4|180
Dewayne Dedmon|2013|C|8.35|9|11|192|210|120|238.8|132
Doug McDermott|2014|SF|7.10|8.75|9.75|147|165|180|218|183
Draymond Green|2012|PF-SF|11.30|9|9.5|141|162|204|235.6|99
Dwight Powell|2014|PF|6.20|9|9.25|186|204|204|234.4|90
E'Twaun Moore|2011|SG|7.60|9|10|102|120|138|191.4|186
Ed Davis|2010|PF|10.00|9.25|10|180|189|108|226.6|84
Elfrid Payton|2014|PG|5.65|8.75|9|102|117|126|185.4|168
Enes Kanter|2011|PF-C|5.90|9.5|10.75|189|207|126|259.2|102
Eric Bledsoe|2010|PG|5.60|8.5|9.75|75|90|120|191.6|162
Erick Green|2013|PG|4.35|8.5|9|90|108|120|178.2|141
Festus Ezeli|2012|C-PF|5.50|9|10.75|189|210|108|264.2|153
Gary Harris|2014|SG|4.55|8.5|9.5|102|126|96|204.8|153
Gordon Hayward|2010|SF|6.90|8.5|9.25|153|168|180|211|165
Gorgui Dieng|2013|C|5.35|9|10|189|201|150|229.6|126
Greg Monroe|2010|PF-C|11.20|8.75|9.5|189|204|114|246.6|111
Harrison Barnes|2012|SF-SG|9.60|9|8.5|156|168|162|227.8|207
Henry Sims|2012|C-PF|7.70|9.25|10|192|213|108|241.2|132
Iman Shumpert|2011|PG-SG|6.50|9|9|123|138|138|221.8|186
Isaiah Canaan|2013|PG|5.90|8.25|9.5|192|72|210|188.4|126
JaMychal Green|2012|PF|9.80|9.25|9.25|168|180|222|217.4|111
Jae Crowder|2012|SF|9.00|9.5|10.5|129|150|138|241.2|183
Jared Cunningham|2012|SG-PG|3.60|8.25|9|114|132|120|187.6|150
Jarnell Stokes|2014|PF|8.20|9.75|10.5|156|174|186|262.8|99
Jerami Grant|2014|SF|3.75|9.25|9.25|150|165|228|214|117
Jeremy Lamb|2012|SG|4.50|8.75|9.25|120|135|168|179.2|204
Jimmy Butler|2011|SF|5.40|9|9|144|165|162|222.2|162
Joe Harris|2014|SG|6.20|8.5|9.75|129|147|144|215|144
John Henson|2012|PF|8.60|9.25|10|180|198|156|216|144
;
run;

proc sql;
	create table ps_union as
		select
			"2014" as year
			,p1415.Name as Player
			,p1415.FG_PCT
			,Round(p1415.FGA/p1415.Games_Played,.1) as FGA
			,Round(p1415._3PM/p1415.Games_Played,.1) as _3PM
			,Round(p1415._3PA/p1415.Games_Played,.1) as _3PA
			,Round(p1415.MIN/p1415.Games_Played,.1) as MIN
			,Round(p1415.AST/p1415.Games_Played,.1) as AST
			,Round(p1415.REB/p1415.Games_Played,.1) as REB
			,Round(p1415.DREB/p1415.Games_Played,.1) as DREB
			,Round(p1415.STL/p1415.Games_Played,.1) as STL
			,Round(p1415.BLK/p1415.Games_Played,.1) as BLK
		from
			work.players_stats_data_raw as p1415
		outer union corr
		select
			"2015" as year
			,p1516.Player
			,p1516.FG_PCT*100 as FG_PCT
			,p1516.FGA
			,p1516._3PM
			,p1516._3PA
			,p1516.MIN
			,p1516.AST
			,p1516.REB
			,p1516.DREB
			,p1516.STL
			,p1516.BLK
		from
			work.players_stats_data_raw_1516 as p1516
		;
	create table masterfile_raw as
		select
				 ps.year
				,ps.Player
				,FG_PCT
				,FGA
				,_3PM
				,_3PA
				,MIN
				,AST
				,REB
				,DREB
				,STL
				,BLK
				,pa.pos
				,pa.body_fat
				,pa.hand_length
				,pa.hand_width
				,pa.height
				,pa.height_shoes
				,pa.stand_reach
				,pa.wingspan
				,pa.weight
		from
			work.ps_union as ps
			left join
				work.player_anthro as pa
			on
				pa.PLAYER = ps.Player
		order by
			PLAYER;
quit;

proc sort nodupkey data=masterfile_raw out=masterfile;
    by Player year;
run;
