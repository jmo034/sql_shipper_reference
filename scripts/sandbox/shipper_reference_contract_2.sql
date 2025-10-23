/* Query to get all Ford shipment references and shipper references */
/* Based on data analysis: party_role_type 3 has shipper references */
/* Optimized for service_contract 299712445 */

SELECT DISTINCT
    sp.fk_shipment_version AS shipment_id,
    sr_booking.reference_string AS bookno,
    prt.name AS party_role_name,
    sr.reference_string AS shipper_reference
FROM 
    "DatalakeStorage_Cleansed".gcss."shipment_party" sp
LEFT JOIN "DatalakeStorage_Cleansed".gcss."party_role_type" prt 
    ON sp.fk_party_role_type = prt.instance_id
LEFT JOIN "DatalakeStorage_Cleansed".gcss."shipment_reference" sr 
    ON sr.fk_shipment_version = sp.fk_shipment_version 
    AND sr.fk_shipment_party_owner = sp.instance_id
LEFT JOIN "DatalakeStorage_Cleansed".gcss."shipment_reference" sr_booking
    ON sr_booking.fk_shipment_version = sp.fk_shipment_version
    AND sr_booking.fk_entity_type_reference_type = '1'
WHERE 
    sp.fk_party_role_type = '3'  -- Party role type that has shipper references
    AND sr.reference_string IS NOT NULL
    AND sp.fk_shipment_version IN (
        SELECT DISTINCT fk_shipment_version 
        FROM "DatalakeStorage_Cleansed".gcss."afls_price" 
        WHERE service_contract = '299712445'
    )
    AND sp.fk_shipment_version = 'JJEM5VC3A3K3B'  -- Uncomment for single shipment testing