/* Dremio version of GCSS query - example shared by John Sogaard from GCSS */
SELECT DISTINCT
    sr.reference_string AS bookno,
    sv.instance_id,
    prt.name,
    sr2.reference_string AS partyref
FROM 
    "DatalakeStorage_Cleansed".gcss.shipment s
INNER JOIN "DatalakeStorage_Cleansed".gcss."shipment_version" sv 
    ON sv.fk_shipment = s.instance_id
INNER JOIN "DatalakeStorage_Cleansed".gcss."shipment_party" sp 
    ON sp.fk_shipment_version = sv.instance_id
INNER JOIN "DatalakeStorage_Cleansed".gcss."party_role_type" prt 
    ON sp.fk_party_role_type = prt.instance_id
LEFT JOIN "DatalakeStorage_Cleansed".gcss."shipment_reference" sr 
    ON sr.fk_shipment_version = sv.instance_id
    AND sr.fk_entity_type_reference_type = '1'
LEFT JOIN "DatalakeStorage_Cleansed".gcss."shipment_reference" sr2 
    ON sr2.fk_shipment_version = sv.instance_id 
    AND sr2.fk_shipment_party_owner = sp.instance_id
WHERE 
    sp.fk_shipment_version = 'J5JR8N0612P3B'
--  AND prt.name = 'Shipper'