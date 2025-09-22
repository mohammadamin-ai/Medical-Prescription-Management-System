( 
	SELECT 
        TradeName AS "نام تجاری",
        UnitPrice AS "قیمت واحد",
        CASE 
            WHEN GenericFlag THEN 'ژنریک'
            ELSE 'غیر ژنریک'
        END AS "نوع دارو",
        'گران‌ترین' AS "رده"
    FROM 
        Medicine
    ORDER BY 
        UnitPrice DESC
    LIMIT 5
)
UNION
( 
	SELECT 
	Tradename AS "نام تجاری",
	UnitPrice AS "قیمت تجاری",
	CASE WHEN GenericFlag THEN 'ژنریک'
	ELSE 'غیر ژنریک'
	END AS "نوع دارو",
	'ارزان ترین' AS "رده"
	FROM Medicine 
	ORDER BY Unitprice ASC 
	LIMIT 5
)
ORDER BY 
    "رده" DESC, "قیمت واحد" DESC;