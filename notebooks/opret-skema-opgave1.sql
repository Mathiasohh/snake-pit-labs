CREATE SCHEMA IF NOT EXISTS opgave1;

CREATE TABLE IF NOT EXISTS opgave1.kunder (
    id SERIAL PRIMARY KEY,
    navn TEXT NOT NULL
);

INSERT into opgave1.kunder (navn) VALUES
('Mathias'),
('Theodor(Far)')
