
-- SEED DATA FOR RAP DATABASE

-- ARTISTS

INSERT INTO artist (name) VALUES
('Travis Scott'),
('Drake'),
('21 Savage'),
('Future'),
('NLE Choppa'),
('Don Toliver'),
('Roddy Ricch'),
('J. Cole'),
('Tems'),
('The Weeknd'),
('Daft Punk'),
('Swae Lee'),
('Ellie Goulding'),
('French Montana'),
('Gunna'),
('Lil Baby'),
('Seedhe Maut'),
('GhAatak'),
('Justin Bieber');

-- =========================
-- PRODUCERS
-- =========================
INSERT INTO producer (name) VALUES
('Metro Boomin'),
('Mike Dean'),
('Wheezy'),
('Murda Beatz');


-- SONGS

INSERT INTO song (title, genre, type, release_year) VALUES
('Walk Em Down', 'Hip-Hop', 'SINGLE', 2020),
('Bandit', 'Hip-Hop', 'SINGLE', 2019),
('SICKO MODE', 'Hip-Hop', 'ALBUM', 2018),
('MELTDOWN', 'Hip-Hop', 'ALBUM', 2023),
('a lot', 'Hip-Hop', 'SINGLE', 2018),
('Life Is Good', 'Hip-Hop', 'SINGLE', 2020),
('Wait For U', 'Hip-Hop', 'SINGLE', 2022),
('Starboy', 'Hip-Hop', 'SINGLE', 2016),
('Unforgettable', 'Hip-Hop', 'SINGLE', 2017),
('Drip Too Hard', 'Hip-Hop', 'SINGLE', 2018),
('Brahamachari', 'Hip-Hop', 'SINGLE', 2021),
('Private Landing', 'Hip-Hop', 'SINGLE', 2023);


-- SONG ↔ ARTIST (PRIMARY)

INSERT INTO song_artist (song_id, artist_id, role)
SELECT s.song_id, a.artist_id, 'primary'
FROM song s
JOIN artist a ON
    (s.title = 'Walk Em Down' AND a.name = 'NLE Choppa') OR
    (s.title = 'Bandit' AND a.name = 'Don Toliver') OR
    (s.title = 'SICKO MODE' AND a.name = 'Travis Scott') OR
    (s.title = 'MELTDOWN' AND a.name = 'Travis Scott') OR
    (s.title = 'a lot' AND a.name = '21 Savage') OR
    (s.title = 'Life Is Good' AND a.name = 'Future') OR
    (s.title = 'Wait For U' AND a.name = 'Future') OR
    (s.title = 'Starboy' AND a.name = 'The Weeknd') OR
    (s.title = 'Unforgettable' AND a.name = 'Swae Lee') OR
    (s.title = 'Drip Too Hard' AND a.name = 'Gunna') OR
    (s.title = 'Brahamachari' AND a.name = 'Seedhe Maut') OR
    (s.title = 'Private Landing' AND a.name = 'Justin Bieber');


-- SONG ↔ ARTIST (FEATURED)

INSERT INTO song_artist (song_id, artist_id, role)
SELECT s.song_id, a.artist_id, 'featured'
FROM song s
JOIN artist a ON
    (s.title = 'Walk Em Down' AND a.name = 'Roddy Ricch') OR
    (s.title = 'Bandit' AND a.name = 'Travis Scott') OR
    (s.title = 'SICKO MODE' AND a.name = 'Drake') OR
    (s.title = 'MELTDOWN' AND a.name = 'Drake') OR
    (s.title = 'a lot' AND a.name = 'J. Cole') OR
    (s.title = 'Life Is Good' AND a.name = 'Drake') OR
    (s.title = 'Wait For U' AND a.name = 'Drake') OR
    (s.title = 'Wait For U' AND a.name = 'Tems') OR
    (s.title = 'Starboy' AND a.name = 'Daft Punk') OR
    (s.title = 'Unforgettable' AND a.name = 'French Montana') OR
    (s.title = 'Drip Too Hard' AND a.name = 'Lil Baby') OR
    (s.title = 'Brahamachari' AND a.name = 'GhAatak') OR
    (s.title = 'Private Landing' AND a.name = 'Don Toliver') OR
    (s.title = 'Private Landing' AND a.name = 'Future');


-- SONG ↔ PRODUCER

INSERT INTO song_producer (song_id, producer_id)
SELECT s.song_id, p.producer_id
FROM song s
JOIN producer p ON
    (s.title = 'SICKO MODE' AND p.name = 'Metro Boomin') OR
    (s.title = 'MELTDOWN' AND p.name = 'Mike Dean') OR
    (s.title = 'Life Is Good' AND p.name = 'Wheezy');


-- QUICK TEST QUERIES

-- Songs with featured artists
SELECT s.title, a.name AS featured_artist
FROM song s
JOIN song_artist sa ON s.song_id = sa.song_id
JOIN artist a ON sa.artist_id = a.artist_id
WHERE sa.role = 'featured';

-- Producers per song
SELECT s.title, p.name AS producer
FROM song s
JOIN song_producer sp ON s.song_id = sp.song_id
JOIN producer p ON sp.producer_id = p.producer_id;
