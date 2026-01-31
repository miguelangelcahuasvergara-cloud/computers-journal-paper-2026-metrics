WITH predictions AS ( 
 SELECT 
    CAST ( 
        JSON_UNQUOTE ( 
            JSON_EXTRACT ( e . value , '$ . timestamp ') 
        ) AS DATETIME 
    ) AS ts , 
    CAST ( 
        JSON_EXTRACT ( e . value , '$ . occupancy ') 
        AS UNSIGNED 
    ) AS pred 
    FROM crowding_weekly_predictions p , 
    JSON_TABLE ( 
        p . projection , 
        '$ [*] ' COLUMNS ( value JSON PATH '$ ') 
    ) AS e 
    WHERE p . routeCode = ' lQJS42uV702J ' 
) , real AS ( 
    SELECT 
        createdAt AS ts , 
        currentOccupancy AS actual 
    FROM buses_states_snapshots 
    WHERE routeCode = ' lQJS42uV702J ' 
    AND createdAt BETWEEN ' 2025 -05 -19 ' AND ' 2025 -05 -25 ' 
) , joined AS ( 
    SELECT 
    ABS ( pred - actual ) / IF ( actual = 0 , 1 , actual ) AS ape 
    FROM predictions p 
    JOIN real r ON p . ts = r . ts 
) 
SELECT
    ROUND ( AVG ( ape ) * 100 , 2) AS MAPE 
FROM joined ; 