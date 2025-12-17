
-- ARTIST TABLE
CREATE TABLE artist (
    artist_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- SONG TABLE
CREATE TABLE song (
    song_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    genre VARCHAR(50),
    type VARCHAR(20) CHECK (type IN ('SINGLE', 'ALBUM'))
);

-- PRODUCER TABLE
CREATE TABLE producer (
    producer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- SONG_ARTIST JUNCTION TABLE
CREATE TABLE song_artist (
    song_id INT NOT NULL,
    artist_id INT NOT NULL,
    role VARCHAR(20) NOT NULL,
    PRIMARY KEY (song_id, artist_id, role),
    FOREIGN KEY (song_id) REFERENCES song(song_id),
    FOREIGN KEY (artist_id) REFERENCES artist(artist_id)
);

-- SONG_PRODUCER JUNCTION TABLE
CREATE TABLE song_producer (
    song_id INT NOT NULL,
    producer_id INT NOT NULL,
    PRIMARY KEY (song_id, producer_id),
    FOREIGN KEY (song_id) REFERENCES song(song_id),
    FOREIGN KEY (producer_id) REFERENCES producer(producer_id)
);
