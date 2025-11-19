Select *
From google
Limit 20;

-- Total number of apps --
Select "app",Count(*)
From google
group by "app";

-- Total free vs paid app --
Select "category",Count(*)
From google
Group By "category";

-- Total apps per category --
Select "category", Count(*) AS total_app
From google
Group By "category"
Order By total_app;

-- Top 5 app by rating --
Select  "app","rating"
From google
Order By "rating" DESC
Limit 5;

-- Top 5 apps by installs --
Select "app","installs"
From google
Order By "installs"
Limit 5;

-- Top 5 most reviewed apps --
Select "app","reviews"
From google
Order By "reviews"
Limit 5;

-- Average number of review per category --
Select "category", Avg("reviews") AS avg_review
From google
Group By "category"
Order By avg_review
Limit 5;

-- Average price of paid app per category ---
Select "category",Avg("price") AS avg_price
From google
Group By "category"
Order By avg_price;

-- Estimated total revenue (price * installer) --
Select ("price"*"installs") AS total_revenue
From google
Where type= "price"
Order By total_revenue DESC;

-- Correlation between Size & rating --
Select Avg("size_MB") AS avg_size, Avg("rating") AS avg_rating
From google

-- Content rating --
Select "category", AVG ("rating") as avg_rating
From google
Group By "category"
Order By avg_rating
limit 5;

-- App last updated --
SELECT "app", "last_updated"
FROM google
WHERE "last_updated" LIKE '2018%';

