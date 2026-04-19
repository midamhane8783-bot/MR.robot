-- SQL script to create tables with primary keys and constraints

CREATE TABLE segments (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE rooms (
    id INT PRIMARY KEY,
    segment_id INT,
    name VARCHAR(255) NOT NULL,
    capacity INT,
    FOREIGN KEY (segment_id) REFERENCES segments(id) ON DELETE CASCADE
);

CREATE TABLE positions (
    id INT PRIMARY KEY,
    room_id INT,
    name VARCHAR(255) NOT NULL,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
);
