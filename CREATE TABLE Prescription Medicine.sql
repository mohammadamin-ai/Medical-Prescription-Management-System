CREATE TABLE Prescription_Medicine (
    Prescription_Id INTEGER NOT NULL,
    TradeName VARCHAR(100) NOT NULL,
    NumOfUnits INTEGER NOT NULL,
    PRIMARY KEY (Prescription_Id, TradeName),
    FOREIGN KEY (Prescription_Id) REFERENCES Prescription(Id),
    FOREIGN KEY (TradeName) REFERENCES Medicine(TradeName)
);