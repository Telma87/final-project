-- Creating the project database
CREATE DATABASE IF NOT EXISTS beyond_disney
CHARACTER SET utf8mb4;

USE beyond_disney;

CREATE TABLE IF NOT EXISTS `films` (
	`film_id` INTEGER NOT NULL,
	`tmdb_id` BIGINT UNIQUE,
	`imdb_id` VARCHAR(20) UNIQUE,
	`title` VARCHAR(255) NOT NULL,
	`original_title` VARCHAR(255),
	`release_year` YEAR NOT NULL,
	`runtime` SMALLINT,
	`original_language` VARCHAR(10),
	`title_type` VARCHAR(20),
	`budget` BIGINT,
	`revenue` BIGINT,
	`tmdb_rating` DECIMAL(5,3),
	`tmdb_vote_count` INTEGER,
	`imdb_rating` DECIMAL(3,1),
	`imdb_vote_count` INTEGER,
	`animation_technique` VARCHAR(50),
	`animation_technique_original` VARCHAR(100),
	`production_countries` TEXT,
	`data_source` VARCHAR(30),
	`visual_style` VARCHAR(50),
	PRIMARY KEY(`film_id`)
);


CREATE TABLE IF NOT EXISTS `studios` (
	`studio_id` INTEGER NOT NULL,
	`studio_name` VARCHAR(255) NOT NULL,
	PRIMARY KEY(`studio_id`)
);


CREATE TABLE IF NOT EXISTS `genres` (
	`genre_id` INTEGER NOT NULL,
	`genre_name` VARCHAR(50) NOT NULL,
	PRIMARY KEY(`genre_id`)
);


CREATE TABLE IF NOT EXISTS `film_studios` (
	`film_id` INTEGER NOT NULL,
	`studio_id` INTEGER NOT NULL,
	PRIMARY KEY(`film_id`, `studio_id`)
);


CREATE TABLE IF NOT EXISTS `film_genres` (
	`film_id` INTEGER NOT NULL,
	`genre_id` INTEGER NOT NULL,
	PRIMARY KEY(`film_id`, `genre_id`)
);


CREATE TABLE IF NOT EXISTS `nominations` (
	`nomination_id` INTEGER NOT NULL,
	`film_id` INTEGER NOT NULL,
	`award_organisation` VARCHAR(50) NOT NULL,
	`category` VARCHAR(100) NOT NULL,
	`award_year` YEAR NOT NULL,
	`winner` BOOLEAN NOT NULL,
	PRIMARY KEY(`nomination_id`)
);


ALTER TABLE `film_studios`
ADD FOREIGN KEY(`studio_id`) REFERENCES `studios`(`studio_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `film_studios`
ADD FOREIGN KEY(`film_id`) REFERENCES `films`(`film_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `film_genres`
ADD FOREIGN KEY(`film_id`) REFERENCES `films`(`film_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `film_genres`
ADD FOREIGN KEY(`genre_id`) REFERENCES `genres`(`genre_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `nominations`
ADD FOREIGN KEY(`film_id`) REFERENCES `films`(`film_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;