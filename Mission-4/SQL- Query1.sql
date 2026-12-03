use games;
SELECT * FROM games_description;

UPDATE games_description
SET genre = 'Action'
WHERE genre = 'Actioned';



UPDATE games_description
SET genre = 'Strategy'
WHERE genre = 'Strategies';

SELECT DISTINCT genre
FROM games_description;

-- Revenue & Publisher Insights
-- Total revenue per game
SELECT 
    game_name,
    SUM(Number_of_purchases * Unit_price) AS Total_Revenue
FROM
    games_revenue gr
        JOIN
    games_description gd ON gr.game_id = gd.game_id
GROUP BY game_name
ORDER BY Total_Revenue DESC;

-- Top 5 games by revenue
SELECT 
    game_name,
    SUM(Number_of_purchases * Unit_price) AS Total_Revenue
FROM
    games_revenue gr
        JOIN
    games_description gd ON gr.game_id = gd.game_id
GROUP BY game_name
ORDER BY Total_Revenue DESC
LIMIT 5; 

-- Top 3 genres by revenue
SELECT 
    gd.genre,
    SUM(Number_of_purchases * Unit_price) AS Total_Revenue
FROM
    games_revenue gr
        JOIN
    games_description gd ON gr.game_id = gd.game_id
GROUP BY gd.genre
ORDER BY Total_Revenue DESC
LIMIT 3;

-- Year with highest revenue
SELECT 
    gd.year_released,
    SUM(Number_of_purchases * Unit_price) AS Total_Revenue
FROM
    games_revenue gr
        JOIN
    games_description gd ON gr.game_id = gd.game_id
GROUP BY year_released
ORDER BY Total_revenue DESC
LIMIT 1;

-- Top publishers by revenue
SELECT 
    gd.publisher,
    SUM(Number_of_purchases * Unit_price) AS Total_Revenue
FROM
    games_revenue gr
        JOIN
    games_description gd ON gr.game_id = gd.game_id
GROUP BY publisher
ORDER BY Total_revenue DESC;

     
     -- Do more expensive game generate more revenue? 
     SELECT game_name,Unit_price,SUM(Number_of_purchases * Unit_price) AS Total_Revenue
     FROM games_description gd
     JOIN games_revenue gr
     ON gd.game_id=gr.game_id
     GROUP BY game_name, Unit_price
     ORDER BY  Unit_price DESC;
     
     SELECT
    CASE
        WHEN gr.Unit_price < 15 THEN 'Under $15'
        WHEN gr.Unit_price < 25 THEN '$15-$24'
        WHEN gr.Unit_price < 35 THEN '$25-$34'
        ELSE '$35+'
    END AS Price_Range,
    SUM(gr.Number_of_purchases * gr.Unit_price) AS Total_Revenue
FROM games_revenue gr
GROUP BY Price_Range
ORDER BY Total_Revenue DESC;

-- 15-24 price is generate the more revenue, 

-- Reviews & Engagement Analysis
-- • Review percentage 
-- Calculate the percentage of customers who left reviews out of the total purchase for each game.
     SELECT 
    gd.game_name,
    gr.Number_of_purchases,
    gv.number_of_reviews_from_purchased_people,
    ROUND(number_of_reviews_from_purchased_people / Number_of_purchases * 100) AS Reviews_percentage
FROM
    games_description gd
        JOIN
    games_reviews gv ON gd.game_id = gv.game_id
        JOIN
    games_revenue gr ON gr.game_id = gd.game_id
    
    ORDER BY Reviews_percentage DESC;
    
    -- Determine the percentage of reviews written in English for each game
     
SELECT 
    gd.game_name,
    gv.number_of_english_reviews,
   Round(number_of_english_reviews/ NULLIF(gv.number_of_reviews_from_purchased_people, 0) * 100, 2) AS English_reviews_percentage
FROM
    games_description gd
        JOIN
    games_reviews gv ON gd.game_id = gv.game_id
	
    ORDER BY English_reviews_percentage DESC;

-- Helpful/Funny tag percentages

SELECT game_name, genre, Helpful, Funny,number_of_reviews_from_purchased_people,
Round(Helpful / number_of_reviews_from_purchased_people * 100 , 2) AS Helpful_Review_percentage,
Round(Funny / number_of_reviews_from_purchased_people * 100 , 2) AS Funny_Review_percentage
FROM games_description gd
LEFT JOIN games_reviews gv
ON gd.game_id = gv.game_id
ORDER BY Helpful_Review_percentage DESC ;

-- Highest helpful % games
SELECT game_name, genre, Helpful, Funny,number_of_reviews_from_purchased_people,
Round(Helpful / number_of_reviews_from_purchased_people * 100 , 2) AS Helpful_Review_percentage,
Round(Funny / number_of_reviews_from_purchased_people * 100 , 2) AS Funny_Review_percentage
FROM games_description gd
LEFT JOIN games_reviews gv
ON gd.game_id = gv.game_id
ORDER BY Helpful_Review_percentage DESC 
LIMIT 1;

--  LOWEST helpful  games 
SELECT game_name, genre, Helpful, Funny,number_of_reviews_from_purchased_people,
Round(Helpful / number_of_reviews_from_purchased_people * 100 , 2) AS Helpful_Review_percentage,
Round(Funny / number_of_reviews_from_purchased_people * 100 , 2) AS Funny_Review_percentage
FROM games_description gd
LEFT JOIN games_reviews gv
ON gd.game_id = gv.game_id
ORDER BY Helpful_Review_percentage ASC 
LIMIT 1;

-- highest funny game
SELECT game_name, genre, Helpful, Funny,number_of_reviews_from_purchased_people,
Round(Helpful / number_of_reviews_from_purchased_people * 100 , 2) AS Helpful_Review_percentage,
Round(Funny / number_of_reviews_from_purchased_people * 100 , 2) AS Funny_Review_percentage
FROM games_description gd
LEFT JOIN games_reviews gv
ON gd.game_id = gv.game_id
ORDER BY Funny_Review_percentage DESC
LIMIT 1;

-- LOWEST FUNNY game
SELECT game_name, genre, Helpful, Funny,number_of_reviews_from_purchased_people,
Round(Helpful / number_of_reviews_from_purchased_people * 100 , 2) AS Helpful_Review_percentage,
Round(Funny / number_of_reviews_from_purchased_people * 100 , 2) AS Funny_Review_percentage
FROM games_description gd
LEFT JOIN games_reviews gv
ON gd.game_id = gv.game_id
ORDER BY Funny_Review_percentage ASC 
LIMIT 1;

-- Highest Helpful genre
SELECT gd.genre, 
Round(SUM(Helpful)/SUM(number_of_reviews_from_purchased_people) * 100 , 2) AS Helpful_Review_percentage
FROM games_description gd
JOIN games_reviews gv
ON gd.game_id = gv.game_id
GROUP BY gd.genre
ORDER BY Helpful_Review_percentage DESC 
LIMIT 1;

-- Lowest Helpful genre
SELECT gd.genre, 
Round(SUM(Helpful)/SUM(number_of_reviews_from_purchased_people) * 100 , 2) AS Helpful_Review_percentage
FROM games_description gd
JOIN games_reviews gv
ON gd.game_id = gv.game_id
GROUP BY gd.genre
ORDER BY Helpful_Review_percentage Asc
LIMIT 1;

-- Highest Funny% Genre

SELECT gd.genre, 
Round(SUM(Funny)/SUM(number_of_reviews_from_purchased_people) * 100 , 2) AS Funny_Review_percentage
FROM games_description gd
JOIN games_reviews gv
ON gd.game_id = gv.game_id
GROUP BY gd.genre
ORDER BY Funny_Review_percentage DESC
LIMIT 1;

-- Lowest Funny % Genre
SELECT gd.genre, 
Round(SUM(Funny)/SUM(number_of_reviews_from_purchased_people) * 100 , 2) AS Funny_Review_percentage
FROM games_description gd
JOIN games_reviews gv
ON gd.game_id = gv.game_id
GROUP BY gd.genre
ORDER BY Funny_Review_percentage ASC
LIMIT 1;


-- Rank Games by Revenue and Reviews 
	-- Use RANK() to rank games by their total revenue within each genre. 
	SELECT game_name, genre,SUM(Number_of_purchases * Unit_price) AS Total_Revenue,
	RANK() OVER(PARTITION by genre ORDER BY SUM(Number_of_purchases * Unit_price) DESC) AS RNK
	From games_description gd
    JOIN games_revenue gr
    ON gd.game_id=gr.game_id
    GROUP BY game_name, genre;
    
    -- Use RANK() to rank games by their total reviews within each genre.
    SELECT game_name, genre,SUM(number_of_reviews_from_purchased_people) AS Total_Review,
    RANK() OVER(PARTITION BY genre ORDER BY SUM(number_of_reviews_from_purchased_people) desc) AS Review_Rank
    From games_description gd
    JOIN games_reviews gv
    ON gd.game_id=gv.game_id
    GROUP BY game_name, genre;
    
    -- Use RANK() to rank games by their total revenue within each genre
 
SELECT de.game_name, de.genre, (rv.Number_of_Purchases * rv.Unit_Price) AS revenue,

RANK() 

OVER 

(PARTITION BY de.genre ORDER BY (rv.Number_of_Purchases * rv.Unit_Price) DESC) AS genre_rank

FROM games_description AS de

JOIN games_revenue AS rv ON rv.game_id = de.game_id;

-- Use RANK() to rank games by their total reviews within each genre
 
SELECT game_name, number_of_reviews_from_purchased_people, genre,
RANK() 
OVER 
(PARTITION BY de.genre ORDER BY re.number_of_reviews_from_purchased_people DESC) AS review_rank
FROM games_description AS de
JOIN games_reviews AS re ON re.game_id = de.game_id;
 
 