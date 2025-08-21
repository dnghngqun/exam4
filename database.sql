-- Create the database
CREATE DATABASE IF NOT EXISTS player_evaluation;

-- Use the database
USE player_evaluation;

-- Create the `indexer` table
CREATE TABLE `indexer` (
  `index_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `valueMin` float NOT NULL,
  `valueMax` float NOT NULL,
  PRIMARY KEY (`index_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Insert initial data into the `indexer` table
INSERT INTO `indexer` (`name`, `valueMin`, `valueMax`) VALUES
('speed', 10, 100),
('strength', 0, 10),
('accurate', 0, 1);

-- Create the `player` table
CREATE TABLE `player` (
  `player_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `full_name` varchar(128) NOT NULL,
  `age` varchar(10) NOT NULL,
  PRIMARY KEY (`player_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Insert sample data into the `player` table
INSERT INTO `player` (`player_id`, `name`, `full_name`, `age`) VALUES
(1, 'C.Ronaldo', 'Cristiano Ronaldo', '39'),
(2, 'Messi', 'Lionel Messi', '37'),
(3, 'Rooney', 'Wayne Rooney', '38'),
(4, 'Beckham', 'David Beckham', '49');


-- Create the `player_index` table
CREATE TABLE `player_index` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `index_id` int(11) NOT NULL,
  `value` float NOT NULL,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE,
  FOREIGN KEY (`index_id`) REFERENCES `indexer` (`index_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Insert sample data into the `player_index` table
INSERT INTO `player_index` (`player_id`, `index_id`, `value`) VALUES
(1, 1, 90),
(1, 2, 90),
(1, 3, 1),
(2, 1, 90),
(2, 2, 80),
(2, 3, 1),
(3, 1, 90),
(3, 2, 90),
(3, 3, 1),
(4, 1, 80),
(4, 2, 70),
(4, 3, 1);
