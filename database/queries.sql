USE skillnest;

-- SHOW THE WHOLE COURSES 
SELECT * FROM courses;

-- Essentials 
SELECT title , trainer , price FROM courses;

-- Published COURSES
SELECT title , trainer , price , published_at FROM courses
WHERE status = 'published';

-- Free Courses 
SELECT title , trainer , level , language , FROM courses
WHERE status = 'published' AND price = 0;

-- Beginner Courses 
SELECT title , trainer , duration , price 
FROM courses WHERE level = 'beginner' AND language = 'fr' AND status = 'published'

-- Courses between 100 - 300 
SELECT title , trainer , level , language 
FROM courses WHERE status = 'published' AND price BETWEEN 100 AND 300;

-- JS courses
SELECT title , trainer , price , level , language 
FROM courses WHERE status = 'published' AND title LIKE '%JavaScript%';

-- Arabic AND English Courses
SELECT title , trainer , price , level , language 
FROM courses WHERE status = 'published' AND language IN('ar' , 'en');

-- Newset to older
SELECT title , trainer , published_at 
FROM courses WHERE status = 'published' ORDER BY published_at DESC;

-- TOP 5 
SELECT title , trainer , rating , subscribers FROM courses 
WHERE status = 'published' ORDER BY rating DESC LIMIT = 5;

-- List of trainers without duplications
SELECT DISTINCT trainer FROM courses ORDER BY trainer;

-- Courses Whithout a rating 
SELECT title , trainer , status FROM courses WHERE rating IS NULL;

