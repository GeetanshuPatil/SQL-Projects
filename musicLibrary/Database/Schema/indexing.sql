
-- 1️ Indexes for song_artist junction table
-- Optimizes joins between song - artist

CREATE INDEX idx_song_artist_song
ON song_artist(song_id);

CREATE INDEX idx_song_artist_artist
ON song_artist(artist_id);

-- 2️ Indexes for song_producer junction table
-- Optimizes joins between song - producer

CREATE INDEX idx_song_producer_song
ON song_producer(song_id);

CREATE INDEX idx_song_producer_producer
ON song_producer(producer_id);

-- 3️ Indexes for lookup/search columns

CREATE INDEX idx_artist_name
ON artist(name);

CREATE INDEX idx_song_title
ON song(title);

-- To verify run each at a time
SHOW INDEX FROM song_artist;
SHOW INDEX FROM song_producer;
SHOW INDEX FROM artist;
SHOW INDEX FROM song;
