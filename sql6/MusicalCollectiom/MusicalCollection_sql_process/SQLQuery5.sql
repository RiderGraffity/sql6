CREATE PROCEDURE ShowAllAlbums
AS
BEGIN
    SELECT a.*, p.Name AS Publisher, s.Name AS Style
    FROM Albums a
    JOIN Publishers p ON a.PublisherId = p.Id
    JOIN Styles s ON a.StyleId = s.Id;
END
GO

CREATE PROCEDURE ShowAlbumsByPublisher
    @PublisherName NVARCHAR(100)
AS
BEGIN
    SELECT a.*, p.Name AS Publisher, s.Name AS Style
    FROM Albums a
    JOIN Publishers p ON a.PublisherId = p.Id
    JOIN Styles s ON a.StyleId = s.Id
    JOIN Styles s ON a.StyleId = s.Id
    WHERE p.Name = @PublisherName;
END
GO

CREATE PROCEDURE ShowMostPopularStyle
AS
BEGIN
    SELECT TOP 1 s.Name AS Style, COUNT(a.Id) AS AlbumCount
    FROM Styles s
    JOIN Albums a ON s.Id = a.StyleId
    GROUP BY s.Name
    ORDER BY AlbumCount DESC;
END
GO

CREATE PROCEDURE ShowAlbumWithMostTracks
    @StyleName NVARCHAR(100)
AS
BEGIN
    IF @StyleName = 'all'
    BEGIN
        SELECT TOP 1 *
        FROM Albums
        ORDER BY TrackCount DESC;
    END
    ELSE
    BEGIN
        SELECT TOP 1 a.*, s.Name AS Style
        FROM Albums a
        JOIN Styles s ON a.StyleId = s.Id
        WHERE s.Name = @StyleName
        ORDER BY a.TrackCount DESC;
    END
END
GO

CREATE PROCEDURE DeleteAlbumsByStyle
    @StyleName NVARCHAR(100)
AS
BEGIN
    DELETE a
    FROM Albums a
    JOIN Styles s ON a.StyleId = s.Id
    WHERE s.Name = @StyleName;

    SELECT @@ROWCOUNT AS DeletedAlbums;
END
GO

CREATE PROCEDURE ShowOldestAndNewestAlbums
AS
BEGIN
    SELECT TOP 1 * 
    FROM Albums
    ORDER BY ReleaseDate ASC;

    SELECT TOP 1 * 
    FROM Albums
    ORDER BY ReleaseDate DESC;
END
GO

CREATE PROCEDURE DeleteAlbumsByWord
    @Word NVARCHAR(100)
AS
BEGIN
    DELETE FROM Albums
    WHERE Title LIKE '%' + @Word + '%';

    SELECT @@ROWCOUNT AS DeletedAlbums;
END
GO