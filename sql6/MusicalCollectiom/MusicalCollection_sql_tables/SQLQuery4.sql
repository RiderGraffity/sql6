CREATE TABLE Publishers (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE Styles (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE Albums (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(150) NOT NULL,
    PublisherId INT,
    StyleId INT,
    ReleaseDate DATE,
    TrackCount INT,
    FOREIGN KEY (PublisherId) REFERENCES Publishers(Id),
    FOREIGN KEY (StyleId) REFERENCES Styles(Id)
);
GO