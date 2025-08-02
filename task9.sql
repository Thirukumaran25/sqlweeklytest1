create database musicstream_db;
use musicstream_db;


CREATE TABLE artists (
    artist_id INT PRIMARY KEY,
    artist_name VARCHAR(100)
);


INSERT INTO artists (artist_id, artist_name) VALUES
(1, 'Taylor Swift'),
(2, 'Ed Sheeran'),
(3, 'Queen');


CREATE TABLE songs (
    song_id INT PRIMARY KEY,
    song_title VARCHAR(200),
    artist_id INT,
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);


INSERT INTO songs (song_id, song_title, artist_id) VALUES
(101, 'Shake It Off', 1),
(102, 'Love Story', 1),
(103, 'Perfect', 2),
(104, 'Bohemian Rhapsody', 3),
(105, 'Another One Bites the Dust', 3),
(106, 'Shape of You', 2);


CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE
);


INSERT INTO users (user_id, username) VALUES
(201, 'Alice'),
(202, 'Bob'),
(203, 'Charlie');


CREATE TABLE play_history (
    play_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    song_id INT,
    play_date_time DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (song_id) REFERENCES songs(song_id)
);



INSERT INTO play_history (user_id, song_id, play_date_time) VALUES
(201, 101, '2025-07-28 10:00:00'),
(201, 101, '2025-07-28 11:00:00'),
(201, 102, '2025-07-28 12:00:00'),
(201, 101, '2025-07-29 09:00:00'),
(201, 102, '2025-07-29 10:00:00'),
(201, 101, '2025-07-30 11:00:00'),
(201, 101, '2025-07-30 12:00:00'),
(201, 102, '2025-07-30 13:00:00'),
(201, 101, '2025-07-31 10:00:00'),
(201, 101, '2025-07-31 11:00:00'),
(201, 102, '2025-07-31 12:00:00'),
(201, 102, '2025-08-01 10:00:00'),
(202, 103, '2025-07-28 15:00:00'),
(202, 103, '2025-07-29 16:00:00'),
(202, 104, '2025-07-30 17:00:00'),
(202, 106, '2025-07-31 18:00:00'),
(202, 105, '2025-08-01 19:00:00'),
(202, 103, '2025-08-02 20:00:00'),
(203, 104, '2025-08-01 08:00:00'),
(203, 105, '2025-08-02 09:00:00');



SELECT
    u.username,
    s.song_title,
    a.artist_name,
    ph.play_date_time
FROM play_history ph
JOIN users u ON ph.user_id = u.user_id
JOIN songs s ON ph.song_id = s.song_id
JOIN artists a ON s.artist_id = a.artist_id
ORDER BY ph.play_date_time DESC;



SELECT
    s.song_title,
    COUNT(ph.play_id) AS total_plays
FROM play_history ph
JOIN songs s ON ph.song_id = s.song_id
GROUP BY s.song_title
ORDER BY total_plays DESC
LIMIT 5;


SELECT
    a.artist_name,
    COUNT(ph.play_id) AS total_plays
FROM play_history ph
JOIN songs s ON ph.song_id = s.song_id
JOIN artists a ON s.artist_id = a.artist_id
GROUP BY a.artist_name
ORDER BY total_plays DESC;


SELECT
    u.username
FROM users u
WHERE u.user_id IN (
    SELECT ph.user_id
    FROM play_history ph
    JOIN songs s ON ph.song_id = s.song_id
    GROUP BY ph.user_id, s.artist_id
    HAVING COUNT(ph.play_id) > 10
)
ORDER BY u.username;



SELECT
    u.username,
    COUNT(ph.play_id) AS total_plays,
    CASE
        WHEN COUNT(ph.play_id) > 10 THEN 'Heavy Listener'
        WHEN COUNT(ph.play_id) > 5 THEN 'Moderate Listener'
        ELSE 'Light Listener'
    END AS listener_category
FROM users u
LEFT JOIN play_history ph ON u.user_id = ph.user_id
GROUP BY u.username
ORDER BY total_plays DESC;



SELECT
    s.song_title,
    a.artist_name
FROM songs s
JOIN artists a ON s.artist_id = a.artist_id
WHERE s.song_title LIKE '%Love%';



