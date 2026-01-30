---- Edit at SSIS
select distinct CONVERT(VARCHAR(10), F.DT,112) AS DT_STR,DT,
[DT_YR],[DT_MO],(DT_YR * 100) + DT_MO as DT_YM,
datename(m,[DT])+' '+cast(datepart(yyyy,[DT]) as varchar) as MonthYear,
CASE 
WHEN F.DT_MO = 1 THEN 'January'
WHEN F.DT_MO = 2 THEN 'February'
WHEN F.DT_MO = 3 THEN 'March'
WHEN F.DT_MO = 4 THEN 'April'
WHEN F.DT_MO = 5 THEN 'May'
WHEN F.DT_MO = 6 THEN 'June'
WHEN F.DT_MO = 7 THEN 'July'
WHEN F.DT_MO = 8 THEN 'August'
WHEN F.DT_MO = 9 THEN 'September'
WHEN F.DT_MO = 10 THEN 'October'
WHEN F.DT_MO = 11 THEN 'November'
WHEN F.DT_MO = 12 THEN 'December'
ELSE NULL END AS DT_MO_STR1,
CASE 
WHEN F.DT_MO = 1 THEN 'Jan'
WHEN F.DT_MO = 2 THEN 'Feb'
WHEN F.DT_MO = 3 THEN 'Mar'
WHEN F.DT_MO = 4 THEN 'Apr'
WHEN F.DT_MO = 5 THEN 'May'
WHEN F.DT_MO = 6 THEN 'Jun'
WHEN F.DT_MO = 7 THEN 'Jul'
WHEN F.DT_MO = 8 THEN 'Aug'
WHEN F.DT_MO = 9 THEN 'Sep'
WHEN F.DT_MO = 10 THEN 'Oct'
WHEN F.DT_MO = 11 THEN 'Nov'
WHEN F.DT_MO = 12 THEN 'Dec'
ELSE NULL END AS DT_MO_STR2

  from [TNTL_BI].[stg].[TEMP_DATE_INDEX] F
  WHERE DT_YR >= YEAR(GETDATE())-2
AND DT_YR <= YEAR(GETDATE())