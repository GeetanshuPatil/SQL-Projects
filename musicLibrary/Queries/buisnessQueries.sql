-- Who are our most productive / valuable artists?
SELECT
    a.name AS artist_name,
    COUNT(sa.song_id) AS total_songs
FROM song_artist sa
JOIN artist a ON sa.artist_id = a.artist_id
WHERE sa.role = 'primary'
GROUP BY a.artist_id, a.name
ORDER BY total_songs DESC;

-- Which artists bring the most collaborations & cross-audience exposure?
SELECT
    a.name AS artist_name,
    COUNT(sa.song_id) AS feature_count
FROM song_artist sa
JOIN artist a ON sa.artist_id = a.artist_id
WHERE sa.role = 'featured'
GROUP BY a.artist_id, a.name
ORDER BY feature_count DESC;

-- Which songs had the highest collaborative effort?
SELECT
    s.title,
    COUNT(sa.artist_id) AS total_artists
FROM song s
JOIN song_artist sa ON s.song_id = sa.song_id
GROUP BY s.song_id, s.title
ORDER BY total_artists DESC;


-- Which artists collaborate with top rappers?
SELECT DISTINCT
    a1.name AS primary_artist,
    a2.name AS featured_artist
FROM song_artist sa1
JOIN song_artist sa2 ON sa1.song_id = sa2.song_id
JOIN artist a1 ON sa1.artist_id = a1.artist_id
JOIN artist a2 ON sa2.artist_id = a2.artist_id
WHERE sa1.role = 'primary'
  AND sa2.role = 'featured'
ORDER BY primary_artist, featured_artist;

-- SHOW HOW MANY TIMES THEY COLLABORATED
SELECT
    a1.name AS primary_artist,
    a2.name AS featured_artist,
    COUNT(*) AS collaboration_count
FROM song_artist sa1
JOIN song_artist sa2 ON sa1.song_id = sa2.song_id
JOIN artist a1 ON sa1.artist_id = a1.artist_id
JOIN artist a2 ON sa2.artist_id = a2.artist_id
WHERE sa1.role = 'primary'
  AND sa2.role = 'featured'
GROUP BY a1.name, a2.name
ORDER BY collaboration_count DESC;

-- Which producers are shaping the sound the most?
SELECT
    p.name AS producer_name,
    COUNT(sp.song_id) AS total_songs
FROM song_producer sp
JOIN producer p ON sp.producer_id = p.producer_id
GROUP BY p.producer_id, p.name
ORDER BY total_songs DESC;

-- Which artist-producer pairs work most often together?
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

-- Which artists benefit the most from features?
SELECT
    a.name,
    COUNT(sa.song_id) AS features_received
FROM song_artist sa
JOIN artist a ON sa.artist_id = a.artist_id
WHERE sa.role = 'featured'
GROUP BY a.artist_id, a.name
ORDER BY features_received DESC;

-- Which songs had maximum creative investment?
SELECT 
    s.title,
    COUNT(DISTINCT sa.artist_id) AS artist_count,
    COUNT(DISTINCT sp.producer_id) AS producer_count
FROM song s
LEFT JOIN song_artist sa ON s.song_id = sa.song_id
LEFT JOIN song_producer sp ON s.song_id = sp.song_id
GROUP BY s.song_id, s.title
ORDER BY artist_count + producer_count DESC;
