/* Query to get expected result based on 253598809.sql context */
/* Using Dremio syntax, inspired by gcss.sql structure */
/* Based on sample data: s.instance_id=DUVIS79552ALB, sv.instance_id=QX3IS79552ALB */
/* Works*/
SELECT DISTINCT
    sp.fk_shipment_version,
    prt.name,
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
    sp.fk_shipment_version = 'QX3IS79552ALB'
    AND prt.name = 'Shipper'