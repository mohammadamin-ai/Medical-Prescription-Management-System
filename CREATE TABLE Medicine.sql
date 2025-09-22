CREATE TABLE Medicine (
    TradeName VARCHAR(100) NOT NULL,
    UnitPrice NUMERIC(10,2) NOT NULL,
    GenericFlag BOOLEAN NOT NULL,
    PRIMARY KEY (TradeName)
);