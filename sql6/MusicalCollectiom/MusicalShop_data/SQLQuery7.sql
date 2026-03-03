INSERT INTO Publishers (Name) VALUES
('Sony Music'), ('Universal Music'), ('Warner Music'), ('EMI');
GO

INSERT INTO Styles (Name) VALUES
('Pop'), ('Rock'), ('Jazz'), ('Hip-Hop');
GO

INSERT INTO Albums (Title, PublisherId, StyleId, ReleaseDate, TrackCount) VALUES
('Pop Hits 2020', 1, 1, '2020-06-10', 12),
('Rock Classics', 2, 2, '2018-09-15', 15),
('Jazz Evening', 3, 3, '2019-11-20', 10),
('Hip-Hop Vibes', 2, 4, '2021-02-05', 14),
('Ultimate Rock', 1, 2, '2022-01-01', 18),
('Smooth Jazz', 4, 3, '2021-05-30', 8),
('Pop Party', 2, 1, '2019-12-12', 13);
GO