-- Who are our most productive artists?
DELIMITER $$

CREATE PROCEDURE get_top_artists()
BEGIN
    SELECT
        a.name AS artist_name,
        COUNT(sa.song_id) AS total_songs
    FROM song_artist sa
    JOIN artist a ON sa.artist_id = a.artist_id
    WHERE sa.role = 'primary'
    GROUP BY a.artist_id, a.name
    ORDER BY total_songs DESC;
END$$

DELIMITER ;
-- Run
CALL get_top_artists();

-- Who drives collaborations and exposure?
DELIMITER $$

CREATE PROCEDURE get_most_featured_artists()
BEGIN
    SELECT
        a.name AS artist_name,
        COUNT(sa.song_id) AS feature_count
    FROM song_artist sa
    JOIN artist a ON sa.artist_id = a.artist_id
    WHERE sa.role = 'featured'
    GROUP BY a.artist_id, a.name
    ORDER BY feature_count DESC;
END$$

DELIMITER ;
-- Run
CALL get_most_featured_artists();

-- Which songs had the most creative investment?
DELIMITER $$

CREATE PROCEDURE get_most_collaborative_songs()
BEGIN
    SELECT
        s.title,
        COUNT(sa.artist_id) AS total_artists
    FROM song s
    JOIN song_artist sa ON s.song_id = sa.song_id
    GROUP BY s.song_id, s.title
    ORDER BY total_artists DESC;
END$$

DELIMITER ;
-- Run
CALL get_most_collaborative_songs();

-- Who collaborates with whom?
DELIMITER $$

CREATE PROCEDURE get_artist_collaborations()
BEGIN
    SELECT
        a1.name AS primary_artist,
        a2.name AS featured_artist
    FROM song_artist sa1
    JOIN song_artist sa2 ON sa1.song_id = sa2.song_id
    JOIN artist a1 ON sa1.artist_id = a1.artist_id
    JOIN artist a2 ON sa2.artist_id = a2.artist_id
    WHERE sa1.role = 'primary'
      AND sa2.role = 'featured'
    ORDER BY primary_artist;
END$$

DELIMITER ;
-- RUN
CALL get_artist_collaborations();

-- Which producers shape the catalog the most?
DELIMITER $$

CREATE PROCEDURE get_top_producers()
BEGIN
    SELECT
        p.name AS producer_name,
        COUNT(sp.song_id) AS total_songs
    FROM song_producer sp
    JOIN producer p ON sp.producer_id = p.producer_id
    GROUP BY p.producer_id, p.name
    ORDER BY total_songs DESC;
END$$

DELIMITER ;
-- Run
CALL get_top_producers();

--  Which artist–producer combos repeat the most?
DELIMITER $$

CREATE PROCEDURE get_artist_producer_pairs()
BEGIN
    SELECT
        a.name AS artist,
        p.name AS producer,
        COUNT(*) AS collaborations
    FROM song s
    JOIN artist a ON s.artist_id = a.artist_id
    JOIN song_producer sp ON s.song_id = sp.song_id
    JOIN producer p ON sp.producer_id = p.producer_id
    GROUP BY a.name, p.name
    ORDER BY collaborations DESC;
END$$

DELIMITER ;
-- Run
CALL get_artist_producer_pairs();
