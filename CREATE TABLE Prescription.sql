CREATE TABLE Prescription (
    Id SERIAL PRIMARY KEY,
    Date DATE NOT NULL,
    Doctor_SSN CHAR(11) NOT NULL,
    Patient_SSN CHAR(11) NOT NULL,
    FOREIGN KEY (Doctor_SSN) REFERENCES Doctor(SSN),
    FOREIGN KEY (Patient_SSN) REFERENCES Patient(SSN)
);