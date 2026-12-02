# Write your MySQL query statement bes

select FirstName,LastName,city,state 
from Person 
left join Address
on Person.personID = Address.personID