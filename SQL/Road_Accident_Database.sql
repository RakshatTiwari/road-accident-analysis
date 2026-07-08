/*
===========================================================
Project    : Road Accident Analysis
Database   : Road Accident Analysis
Author     : Rakshat Tiwari
Tools      : SQL Server, SSMS, Power BI
Dataset    : road_accident.csv

Description:
This script creates the database and road_accident table 
used for SQL analysis and Power BI dashboard development.
===========================================================
*/

CREATE DATABASE [Road Accident Analysis]
GO

USE [Road Accident Analysis]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo.road_accident]
(
	[accident_index] [varchar](50) NULL,
	[accident_date] [date] NULL,
	[day_of_week] [varchar](50) NULL,
	[junction_control] [varchar](50) NULL,
	[junction_detail] [varchar](50) NULL,
	[accident_severity] [varchar](50) NULL,
	[light_conditions] [varchar](50) NULL,
	[local_authority] [varchar](50) NULL,
	[carriageway_hazards] [varchar](50) NULL,
	[number_of_casualties] [tinyint] NULL,
	[number_of_vehicles] [tinyint] NULL,
	[police_force] [varchar](50) NULL,
	[road_surface_conditions] [varchar](50) NULL,
	[road_type] [varchar](50) NULL,
	[speed_limit] [tinyint] NULL,
	[time] [time](7) NULL,
	[urban_or_rural_area] [varchar](50) NULL,
	[weather_conditions] [varchar](50) NULL,
	[vehicle_type] [varchar](50) NULL
) ON [PRIMARY]
GO

/*
===========================================================
Import Instructions

1. Open SQL Server Management Studio (SSMS).
2. Execute this script.
3. Right-click the database:
      Road Accident Analysis
4. Select:
      Tasks → Import Flat File
5. Choose:
      Dataset/road_accident.csv
6. Complete the import wizard.
7. Execute:
      SQL/Road_Accident_Queries.sql

===========================================================
*/
