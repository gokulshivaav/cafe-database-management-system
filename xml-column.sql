
ALTER TABLE [Order]
ADD OrderNotes XML;


UPDATE [Order] SET OrderNotes = '<Notes><Note type="special">No onions please</Note></Notes>' WHERE OrderID = 1;
UPDATE [Order] SET OrderNotes = '<Notes><Note type="allergy">Nut allergy</Note></Notes>' WHERE OrderID = 2;
UPDATE [Order] SET OrderNotes = '<Notes><Note type="special">Window seat requested</Note></Notes>' WHERE OrderID = 3;
UPDATE [Order] SET OrderNotes = '<Notes><Note type="allergy">Gluten free</Note></Notes>' WHERE OrderID = 4;
UPDATE [Order] SET OrderNotes = '<Notes><Note type="special">Birthday cake on the side</Note></Notes>' WHERE OrderID = 5;
UPDATE [Order] SET OrderNotes = '<Notes><Note type="special">Extra napkins</Note></Notes>' WHERE OrderID = 6;
UPDATE [Order] SET OrderNotes = '<Notes><Note type="allergy">Dairy free</Note></Notes>' WHERE OrderID = 7;