
-- 1️ Restrict artist roles to valid values
ALTER TABLE song_artist
ADD CONSTRAINT chk_song_artist_role
CHECK (role IN ('primary', 'featured'));

-- 2️ Prevent duplicate artist–song–role mappings
ALTER TABLE song_artist
ADD CONSTRAINT uq_song_artist_role
UNIQUE (song_id, artist_id, role);

-- 3️ Prevent duplicate producer–song mappings
ALTER TABLE song_producer
ADD CONSTRAINT uq_song_producer
UNIQUE (song_id, producer_id);

-- 4️ Ensure song type validity
ALTER TABLE song
ADD CONSTRAINT chk_song_type
CHECK (type IN ('SINGLE', 'ALBUM'));
