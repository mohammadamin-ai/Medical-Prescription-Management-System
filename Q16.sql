WITH DrugSets AS (
    SELECT 
        P.Id AS PrescriptionId,
        ARRAY_AGG(DISTINCT PM.TradeName ORDER BY PM.TradeName) AS Drugs
    FROM Prescription P
    JOIN Prescription_Medicine PM ON P.Id = PM.prescription_id
    GROUP BY P.Id
),
PairwiseSimilarity AS (
    SELECT 
        d1.PrescriptionId AS Presc1,
        d2.PrescriptionId AS Presc2,
        CARDINALITY(ARRAY(
            SELECT UNNEST(d1.Drugs)
            INTERSECT
            SELECT UNNEST(d2.Drugs)
        )) AS CommonCount,
        CARDINALITY(d1.Drugs) AS Count1,
        CARDINALITY(d2.Drugs) AS Count2
    FROM DrugSets d1
    JOIN DrugSets d2 ON d1.PrescriptionId < d2.PrescriptionId
    WHERE d1.Drugs <> d2.Drugs
)
SELECT p1.*, p2.*
FROM PairwiseSimilarity ps
JOIN Prescription p1 ON ps.Presc1 = p1.Id
JOIN Prescription p2 ON ps.Presc2 = p2.Id
ORDER BY ps.CommonCount DESC
LIMIT 1;
