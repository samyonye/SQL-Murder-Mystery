# SQL-Murder-Mystery
Solved the SQL Murder Mystery by analyzing a relational database using SQL. Identified the murderer and the mastermind through structured queries, joins, and logical deduction demonstrating strong problem-solving and data analysis skills.


Introduction

This document provides a complete and structured explanation of the SQL-based investigation carried out to solve a murder case in SQL City. The objective was to identify both the direct murderer and the mastermind who ordered the crime using relational database queries.

Become a member

The investigation relies entirely on SQL queries executed against a fictional police database consisting of crime reports, personal records, gym memberships, vehicle registrations, interviews, and event attendance logs.

Case Background

Crime Type: Murder
Date: January 15, 2018
City: SQL City
The detective lost the original crime scene report, and the investigation began by retrieving it from the database based on the remembered details.

Retrieving the Crime Scene Report

The first step was to confirm the crime details using the crime scene report table.

SELECT *
FROM crime_scene_report
WHERE date = 20180115
  AND city = 'SQL City'
  AND crime_type = 'murder';
  
Outcome

The query confirmed:

A murder occurred on January 15, 2018
The location was SQL City
Security footage indicated two witnesses
Press enter or click to view image in full size

Identifying the Witnesses

Witness 1: Northwestern Dr
The first witness was described as living in the last house on Northwestern Dr.

SELECT *
FROM person
WHERE address_street_name = 'Northwestern Dr'
ORDER BY address_number DESC;


Result:

Name: Morty Schapiro
License ID: 118009
Press enter or click to view image in full size

Witness 2: Franklin Ave

The second witness was named Annabel, living somewhere on Franklin Ave.

SELECT *
FROM person
WHERE name LIKE 'Annabel%'
  AND address_street_name = 'Franklin Ave';


Result:

Name: Annabel Miller
Person ID: 16371
Press enter or click to view image in full size

Witness Interviews

The interviews provided critical evidence.

SELECT *
FROM interview
WHERE person_id IN (14887, 16371);


Key Information Obtained

Morty Schapiro stated:

The suspect carried a Get Fit Now Gym bag
Membership ID started with “48Z”
Only Gold members have those bags
The getaway car plate contained “H42W”


Annabel Miller stated:

She witnessed the murder
She recognized the killer from the gym
She saw him there on January 9, 2018
Press enter or click to view image in full size

Gym Membership Investigation

Step 1: Identify Gold Members with ID starting “48Z”

SELECT *
FROM get_fit_now_member
WHERE id LIKE '48Z%'
  AND membership_status = 'gold';


Suspects Identified:

Joe Germuska (48Z7A)
Jeremy Bowers (48Z55)


Step 2: Confirm Gym Presence on January 9, 2018

SELECT *
FROM get_fit_now_check_in
WHERE check_in_date = 20180109
  AND membership_id IN ('48Z7A', '48Z55');


Result:

Both suspects were present at the gym


Vehicle Plate Verification

To confirm the suspect using the partial plate number (H42W), a join was performed between drivers license and person.

SELECT dl.plate_number, p.name
FROM drivers_license AS dl
JOIN person AS p
  ON dl.id = p.license_id
WHERE dl.plate_number LIKE '%H42W%';
Outcome
Jeremy Bowers matched the vehicle description


Killer Confirmation

Jeremy Bowers was identified as the murderer.

SELECT *
FROM interview
WHERE person_id = 67318;


Confession Details

Jeremy admitted:

He was hired to commit the murder
The person who hired him was a wealthy woman


Identifying the Mastermind

Description Provided by Jeremy
Female
Red hair
Height between 65–67 inches
Drives a Tesla Model S
Attended the SQL Symphony Concert three times in December 2017


Filtering Suspects by Physical and Vehicle Traits

SELECT *
FROM drivers_license
WHERE gender = 'female'
  AND hair_color = 'red'
  AND height BETWEEN 65 AND 67
  AND car_make = 'Tesla'
  AND car_model = 'Model S';


Result:

Three potential suspects identified


Event Attendance Analysis

SELECT person_id, COUNT(*) AS attendance_count
FROM facebook_event_checkin
WHERE event_name = 'SQL Symphony Concert'
  AND date BETWEEN 20171201 AND 20171231
GROUP BY person_id
HAVING COUNT(*) = 3;


Outcome

Person ID 99716 attended exactly three times


Final Identification

SELECT *
FROM person
WHERE id = 99716;


Mastermind Identified

Name: Miranda Priestly


Final Conclusion

Murderer: Jeremy Bowers
Person who ordered the murder: Miranda Priestly
This case was successfully solved using systematic SQL querying, relational joins, and logical elimination based on witness testimony and factual records.

Key Skills Demonstrated
Data filtering with WHERE
Sorting and pattern matching
Table joins
Logical deduction using SQL
Translating real-world clues into database queries
