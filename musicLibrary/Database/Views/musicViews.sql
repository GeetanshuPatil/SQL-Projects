-- Songs with ALL Artists & Roles
CREATE VIEW v_song_artists AS
SELECT
    s.song_id,
    s.title AS song_title,
    a.artist_id,
    a.name AS artist_name,
    sa.role
FROM song s
JOIN song_artist sa ON s.song_id = sa.song_id
JOIN artist a ON sa.artist_id = a.artist_id;

-- View: Featured Artists Only
CREATE VIEW v_featured_artists AS
SELECT
    s.song_id,
    s.title AS song_title,
    a.artist_id,
    a.name AS featured_artist
FROM song s
JOIN song_artist sa ON s.song_id = sa.song_id
JOIN artist a ON sa.artist_id = a.artist_id
WHERE sa.role = 'featured';

-- View: Songs with Producers
CREATE VIEW v_song_producers AS
SELECT
    s.song_id,
    s.title AS song_title,
    p.producer_id,
    p.name AS producer_name
FROM song s
JOIN song_producer sp ON s.song_id = sp.song_id
JOIN producer p ON sp.producer_id = p.producer_id;

-- View: Primary Artist per Song
CREATE VIEW v_primary_artist_per_song AS
SELECT
    s.song_id,
    s.title AS song_title,
    a.artist_id,
    a.name AS primary_artist
FROM song s
JOIN song_artist sa ON s.song_id = sa.song_id
JOIN artist a ON sa.artist_id = a.artist_id
WHERE sa.role = 'primary';

-- View: Artist Collaboration Pairs
CREATE VIEW v_artist_collaborations AS
SELECT
    s.song_id,
    s.title AS song_title,
    a1.name AS primary_artist,
    a2.name AS featured_artist
FROM song s
JOIN song_artist sa1 ON s.song_id = sa1.song_id AND sa1.role = 'primary'
JOIN song_artist sa2 ON s.song_id = sa2.song_id AND sa2.role = 'featured'
JOIN artist a1 ON sa1.artist_id = a1.artist_id
JOIN artist a2 ON sa2.artist_id = a2.artist_id;

-- Artists with their songs and genre
CREATE VIEW v_artist_genre_songs AS
SELECT
    a.artist_id,
    a.name AS artist_name,
    s.genre,
    s.song_id,
    s.title AS song_title,
    sa.role
FROM song s
JOIN song_artist sa ON s.song_id = sa.song_id
JOIN artist a ON sa.artist_id = a.artist_id;


-- Run each at a time to use these views
SELECT * FROM v_song_artists;
SELECT * FROM v_featured_artists;
SELECT * FROM v_song_producers;
SELECT * FROM v_primary_artist_per_song;
SELECT * FROM v_artist_collaborations;
SELECT * FROM V_ARTIST_GENRE_SONGS;
