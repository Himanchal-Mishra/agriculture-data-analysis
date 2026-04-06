 CREATE OR REPLACE STORAGE INTEGRATION PBI_Integration
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = 'S3'
  ENABLED = TRUE
  STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::669237838374:role/powerbi.role'
  STORAGE_ALLOWED_LOCATIONS = ('s3://powerbi.projectory/')
  COMMENT = 'Optional Comment'


  //description Integration Object
  desc integration PBI_Integration;

//drop integration PBI_Integration


//drop database PowerBI

CREATE database PowerBI;

create schema PBI_Data;

create table PBI_Dataset (
Year int,	Location string,	Area	int,
Rainfall	float, Temperature	float, Soil_type string,
Irrigation	string, yeilds	int,Humidity	float,
Crops	string,price	int,Season string



);

select * from PBI_Dataset;

//drop database test;

create stage PowerBI.PBI_Data.pbi_stage
url = 's3://powerbi.projectory'
storage_integration = PBI_Integration

//desc stage s1

//drop stage s1;


copy into PBI_Dataset 
from @pbi_stage
file_format = (type=csv field_delimiter=',' skip_header=1 )
on_error = 'continue'

list @pbi_stage


create table agriculture as 
select * from pbi_dataset;

SELECT * FROM AGRICULTURE;

UPDATE AGRICULTURE
SET RAINFALL = 1.1 * RAINFALL;

UPDATE AGRICULTURE 
SET RAINFALL = 0.9 * RAINFALL;


ALTER TABLE agriculture
ADD COLUMN year_group STRING;

//update year_group = Y1
update agriculture 
set year_group = 'Y1'
where year >= 2004 and year <=2009;


//update year_group = Y2
update agriculture 
set year_group = 'Y2'
where year >= 2010 and year <=2015;


//update year_group = Y3
update agriculture 
set year_group = 'Y3'
where year >= 2016 and year <=2019;

//Rainfall_Groups
//min 230  max 3693

//rainfall 230 & 1200 - low
//rainfall 1200 & 2000 - medium
//rainfall 2000 & 3693 - high

alter table agriculture 
add rainfall_groups string;

select * from agriculture;

update agriculture
set rainfall_groups = 'Low'
where rainfall >= 230 and rainfall <=1200;

update agriculture 
set rainfall_groups = 'Medium'
where rainfall >= 1201 and rainfall <=2000;

update agriculture
set rainfall_groups = 'High'
where rainfall >=2001 and rainfall <=3693;

select * from agriculture;