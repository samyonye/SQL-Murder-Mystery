-- A crime has taken place and the detective needs your help 
--the detective gave you a crime scene report, but you somehow lost it.
--you vaguely remember that the crime was a murder that occurred sometimes on jan 15 2018
--andit took place in SQL city .
-- start by retrieving  the corresponding crime scene report from the police department database

select * from crime_scene_report

--first task is to find the following points: crime was a murder that occurred sometimes on jan 15 
--andit took place in SQL city .

select * from crime_scene_report
where date = 20180115 and city = 'SQL City' and crime_type = 'murder'

--Security footage shows that there were 2 witnesses.
--The first witness lives at the last house on "Northwestern Dr". 
--The second witness, named Annabel, lives somewhere on "Franklin Ave".


select * from person

--The first witness lives at the last house on "Northwestern Dr"
select * from person
where address_street_name = 'Northwestern Dr'
order by address_number desc

--first witness: Morty Schapiro, license id 118009, address number 4919, stays on Northwestern Dr, ssn 111564949

---find witness 2: The second witness, named Annabel, lives somewhere on "Franklin Ave".
select * from person 
where name like 'Annabel%'
and address_street_name = 'Franklin Ave'

-- witness 2 is Annabel Miller, id 490173, address 103, stays on Franklin Ave, ssn 318771143

--find the interview script of the witnesses
select * from interview
where person_id in (14887,16371)

--morty said I heard a gunshot and then saw a man run out. 
--He had a "Get Fit Now Gym" bag. 
--The membership number on the bag started with "48Z".
--Only gold members have those bags.
--The man got into a car with a plate that included "H42W".

--annabel said I saw the murder happen, and
--I recognized the killer from my gym when I was working out last week on January the 9th.

select * from get_fit_now_member
where id like '48Z%' and membership_status = 'gold'

--Suspect 1 - Joe Germuska with id 48Z7A, person id 28819, membership start date 20160305, membership status is gold
--Suspect 2 - Jeremy Bowers with is 48Z55, person id 67318, membership start date 20160101, membership status is gold

select * from get_fit_now_check_in
where check_in_date = 20180109 and membership_id in ('48Z7A','48Z55')

select * from person
-- it appears both suspect were at the gym on the 9th hence, a good work around would be to query the details of
--based of license number. to do that we could join the two table person table
--and license-number

create table license_and_person_table as (select dl.age,dl.height, dl.hair_color, dl.plate_number,dl.car_make, dl.car_model,P.name, p.ssn, p.address_street_name, p.id
from drivers_license as dl
left join person as p
on dl.id = p.license_id)

SELECT * FROM license_and_person_table

select dl.age,dl.height, dl.hair_color, dl.plate_number,dl.car_make, dl.car_model,P.name, p.ssn, p.address_street_name, p.id
from drivers_license as dl
left join person as p
on dl.id = p.license_id
where plate_number like '%H42W%' or plate_number like 'H42W%' or plate_number like '%H42W'

--Jeremy Bowers is the killer
-- his statement from the interview table
select * from interview
where person_id = '67318'

--I was hired by a woman with a lot of money. 
--I don't know her name but I know she's around 5'5" (65") or 5'7" (67"). 
--She has red hair and she drives a Tesla Model S. 
--I know that she attended the SQL Symphony Concert 3 times in December 2017.

 create table suspect as (select * from drivers_license 
where gender = 'female'
and hair_color = 'red'
and height between 65 and 67
and car_make = 'Tesla'
and car_model = 'Model S')

select * from suspect
--the id for the three suspect are 202298, 291182, 918773

select * from facebook_event_checkin
where event_name = 'SQL Symphony Concert'
and date between 20171201 and 20171231


--lets join the suspect table with person table so we could align the suspect with their name
select s.id, s.age, s.height, s.car_make, s.car_model, p.id as persons_id, p.name, p.address_street_name
from suspect as s
right join person as p
on s.id = p.license_id

--check folks who came thrice to the symphony concert

select * from facebook_event_checkin
where event_name = 'SQL Symphony Concert'
and date between 20171201 and 20171231
and person_id in (99716, 90700, 78881)


--the culprit has the person id 99716

select * from person
where id = '99716'

--the culprit name is Miranda Priestly
