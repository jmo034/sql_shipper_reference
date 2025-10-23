/* Query to get shipper references filtered by service contract 299712445 */
/* Using Dremio syntax, inspired by gcss.sql structure */
/* Enhanced with AFLS_PRICE service_contract filter for performance */
/* Based on expected_result.sql with service_contract optimization */

SELECT DISTINCT
    sp.fk_shipment_version,
    prt.name,
    sr.reference_string AS party_reference,
    ap.service_contract
FROM 
    "DatalakeStorage_Cleansed".gcss."afls_price" ap
INNER JOIN "DatalakeStorage_Cleansed".gcss."shipment_version" sv 
    ON ap.fk_shipment_version = sv.instance_id
INNER JOIN "DatalakeStorage_Cleansed".gcss.shipment s
    ON sv.fk_shipment = s.instance_id
INNER JOIN "DatalakeStorage_Cleansed".gcss."shipment_party" sp 
    ON sp.fk_shipment_version = sv.instance_id
INNER JOIN "DatalakeStorage_Cleansed".gcss."party_role_type" prt 
    ON TRIM(sp.fk_party_role_type) = TRIM(prt.instance_id)
LEFT JOIN "DatalakeStorage_Cleansed".gcss."shipment_reference" sr 
    ON sr.fk_shipment_version = sv.instance_id 
    AND sr.fk_shipment_party_owner = sp.instance_id
WHERE 
    ap.service_contract = '299712445'
    AND prt.name = 'Shipper'
--    AND sp.fk_shipment_version = 'QX3IS79552ALB'
ORDER BY sp.fk_shipment_version