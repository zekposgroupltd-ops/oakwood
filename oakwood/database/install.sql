-- Run this entire file in the EthioDeploy MySQL SQL editor.
CREATE TABLE IF NOT EXISTS users (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL, email VARCHAR(190) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS movies (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, tmdb_id BIGINT NULL, title VARCHAR(200) NOT NULL,
 slug VARCHAR(220) NOT NULL UNIQUE, synopsis TEXT, poster_url VARCHAR(600), backdrop_url VARCHAR(600),
 release_year SMALLINT NULL, runtime_minutes SMALLINT NULL, content_type ENUM('movie','series') NOT NULL DEFAULT 'movie',
 genres VARCHAR(255), rating DECIMAL(3,1) NULL, language VARCHAR(80) DEFAULT 'English', region VARCHAR(80) DEFAULT 'International',
 is_featured TINYINT(1) NOT NULL DEFAULT 0, is_published TINYINT(1) NOT NULL DEFAULT 1,
 playback_url TEXT NULL, playback_rights_verified TINYINT(1) NOT NULL DEFAULT 0,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, INDEX idx_featured(is_featured), INDEX idx_type(content_type), FULLTEXT KEY ft_catalogue(title,synopsis,genres)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS watchlist (user_id BIGINT UNSIGNED NOT NULL, movie_id BIGINT UNSIGNED NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY(user_id,movie_id), FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE, FOREIGN KEY(movie_id) REFERENCES movies(id) ON DELETE CASCADE) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS watch_history (id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,user_id BIGINT UNSIGNED NOT NULL,movie_id BIGINT UNSIGNED NOT NULL,progress_seconds INT UNSIGNED NOT NULL DEFAULT 0,updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,UNIQUE KEY user_movie(user_id,movie_id),FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,FOREIGN KEY(movie_id) REFERENCES movies(id) ON DELETE CASCADE) ENGINE=InnoDB;
INSERT IGNORE INTO movies(title,slug,synopsis,release_year,content_type,genres,rating,region,is_featured,is_published,playback_rights_verified) VALUES
('The Last Horizon','the-last-horizon','Illustrative placeholder title. Replace with a film you have permission to list and distribute.',2025,'movie','Adventure, Sci-Fi',8.4,'Hollywood',1,1,0),
('Echoes of Lagos','echoes-of-lagos','Illustrative placeholder title. Replace with a film you have permission to list and distribute.',2025,'movie','Drama, Thriller',8.1,'Nollywood',0,1,0),
('Red Dust','red-dust','Illustrative placeholder title. Replace with a film you have permission to list and distribute.',2024,'movie','Action, Drama',7.9,'African Cinema',0,1,0),
('The Quiet House','the-quiet-house','Illustrative placeholder title. Replace with a film you have permission to list and distribute.',2025,'movie','Mystery, Horror',7.7,'Hollywood',0,1,0),
('Beyond the Creek','beyond-the-creek','Illustrative placeholder title. Replace with a film you have permission to list and distribute.',2024,'movie','Drama',8.2,'Nollywood',0,1,0),
('City of Glass','city-of-glass','Illustrative placeholder title. Replace with a series you have permission to list and distribute.',2025,'series','Crime, Thriller',8.0,'Hollywood',0,1,0),
('The Long Weekend','the-long-weekend','Illustrative placeholder title. Replace with a film you have permission to list and distribute.',2023,'movie','Comedy, Romance',7.5,'Nollywood',0,1,0),
('Wild Earth','wild-earth','Illustrative placeholder title. Replace with a series you have permission to list and distribute.',2024,'series','Documentary',8.6,'African Cinema',0,1,0);
