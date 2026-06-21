
----Before ULEZ expansion Average AirPollutant value:

SELECT Species, ROUND(AVG(Value),2) AS AirPollutantValue 
FROM AirPollutant 
WHERE ULEZ='PreULEZ'
AND Species IN('NO' ,'NO2', 'NOX', 'PM10', 'SO2')
GROUP BY Species;

 -------Post ULEZ expansion Average AirPollutant value:
 
SELECT Species, ROUND(AVG(Value),2) AS AirPollutantValue 
FROM AirPollutant 
WHERE ULEZ='PostULEZ'
AND Species IN('NO' ,'NO2', 'NOX', 'PM10', 'SO2')
GROUP BY Species;

-------- Time Periods Nitrogen Dioxide higher average PreUlez
SELECT Species, ROUND(AVG(value),2) AS PollutantValue, Time
FROM AirPollutant
WHERE  ULEZ ='PreULEZ' AND Species='NO2'
GROUP BY Time
HAVING AVG(Value)> (SELECT AVG(Value) FROM AirPollutant WHERE Species='NO2')
ORDER BY PollutantValue DESC;


------- Predominant airpollutant PreULEZ
SELECT Species, ROUND(AVG(Value),2) AS PollutantValue
FROM AirPollutant 
WHERE ULEZ='PreULEZ'
GROUP BY Species
ORDER BY AVG(Value) DESC
LIMIT 1;

------- Predominant airpollutant PostULEZ
SELECT Species, ROUND(AVG(Value),2) AS PollutantValue
FROM AirPollutant 
WHERE ULEZ='PostULEZ'
GROUP BY Species
ORDER BY AVG(Value) DESC
LIMIT 1;

-------- Hours of Day Nitrogen Dioxide higher average Post ULEZ
SELECT Species, ROUND(AVG(Value),2) NO2_Value, Time
FROM AirPollutant
WHERE ULEZ='PostULEZ' AND Species='NO2'
GROUP BY Time
HAVING AVG(Value)> (SELECT AVG(Value) FROM AirPollutant WHERE Species='NO2' AND ULEZ='PostULEZ')
ORDER BY AVG(Value) DESC;
