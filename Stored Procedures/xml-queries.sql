
SELECT
    O.OrderID,
    O.OrderDate,
    C.FirstName + ' ' + C.LastName                             AS CustomerName,
    O.OrderNotes.value('(Notes/Note)[1]', 'VARCHAR(100)')      AS NoteText,
    O.OrderNotes.value('(Notes/Note/@type)[1]', 'VARCHAR(50)') AS NoteType
FROM [Order] O
JOIN Customer C ON O.CustomerID = C.CustomerID
WHERE O.OrderNotes IS NOT NULL
ORDER BY O.OrderID ASC;


UPDATE [Order]
SET OrderNotes.modify('
    insert <Note type="staff">Handle with care</Note>
    into (Notes)[1]
')
WHERE OrderID = 1;


SELECT OrderID, OrderNotes FROM [Order] WHERE OrderID = 1;


SELECT
    O.OrderID,
    O.OrderDate,
    C.FirstName + ' ' + C.LastName                        AS CustomerName,
    O.OrderNotes.value('(Notes/Note)[1]', 'VARCHAR(100)') AS AllergyNote
FROM [Order] O
JOIN Customer C ON O.CustomerID = C.CustomerID
WHERE O.OrderNotes.exist('(Notes/Note[@type="allergy"])') = 1
ORDER BY O.OrderDate ASC;