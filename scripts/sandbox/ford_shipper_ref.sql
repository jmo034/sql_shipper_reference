/* Query to get all Ford shipment_ids with their Shipper party references */
/* Uses LEFT JOIN between ford_shipment.sql results and expected_result.sql */
/* Dremio SQL syntax */

SELECT 
    fs.shipment_id,
    shipper.party_reference
FROM 
    (
        -- Ford shipments query (equivalent to ford_shipment.sql)
        SELECT DISTINCT sv.instance_id AS shipment_id 
        FROM "DatalakeStorage_Cleansed".gcss.shipment s
        INNER JOIN "DatalakeStorage_Cleansed".gcss."shipment_version" sv 
            ON sv.fk_shipment = s.instance_id
        WHERE sv.instance_id = 'QX3IS79552ALB'
        -- Add your ford_shipment.sql WHERE conditions here
    ) fs
LEFT JOIN 
    (
        -- Shipper party references query (from expected_result.sql)
        SELECT DISTINCT
            sp.fk_shipment_version AS shipment_id,
            sr.reference_string AS party_reference
        FROM 
            "DatalakeStorage_Cleansed".gcss.shipment s
        INNER JOIN "DatalakeStorage_Cleansed".gcss."shipment_version" sv 
            ON sv.fk_shipment = s.instance_id
        INNER JOIN "DatalakeStorage_Cleansed".gcss."shipment_party" sp 
            ON sp.fk_shipment_version = sv.instance_id
        INNER JOIN "DatalakeStorage_Cleansed".gcss."party_role_type" prt 
            ON TRIM(sp.fk_party_role_type) = TRIM(prt.instance_id)
        LEFT JOIN "DatalakeStorage_Cleansed".gcss."shipment_reference" sr 
            ON sr.fk_shipment_version = sv.instance_id 
            AND sr.fk_shipment_party_owner = sp.instance_id
        WHERE 
            prt.name = 'Shipper'
    ) shipper
    ON fs.shipment_id = shipper.shipment_id
ORDER BY fs.shipment_id