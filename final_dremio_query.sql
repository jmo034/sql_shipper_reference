-- Final Optimized Dremio Query
-- Replicates GCSS query logic with Ford service contract filtering (299712445)
-- Based on data analysis of shipment 'J5JR8N0612P3B'

WITH ford_service_contract AS (
    -- Filter for Ford service contract 299712445 early to reduce data volume
    SELECT DISTINCT fk_shipment_version
    FROM "DatalakeStorage_Cleansed".gcss.afls_price
    WHERE service_contract = '299712445'
),
shipment_references_type1 AS (
    -- Get booking references (type 1) for Ford shipments
    SELECT 
        sr.fk_shipment_version,
        sr.reference_string as bookno,
        sr.fk_shipment_party_owner
    FROM "DatalakeStorage_Cleansed".gcss.shipment_reference sr
    INNER JOIN ford_service_contract fsc ON sr.fk_shipment_version = fsc.fk_shipment_version
    WHERE sr.fk_entity_type_reference_type = '1'
      AND sr.fk_shipment_party_owner IS NOT NULL
),
party_references AS (
    -- Get party references for each shipment party
    SELECT 
        sref.fk_shipment_version,
        sref.fk_shipment_party_owner,
        sref.reference_string as partyref
    FROM "DatalakeStorage_Cleansed".gcss.shipment_reference sref
    INNER JOIN ford_service_contract fsc ON sref.fk_shipment_version = fsc.fk_shipment_version
    WHERE sref.fk_shipment_party_owner IS NOT NULL
)
SELECT DISTINCT
    sr1.bookno,
    prt.name,
    pr.partyref
FROM shipment_references_type1 sr1
INNER JOIN "DatalakeStorage_Cleansed".gcss.shipment_version sv 
    ON sr1.fk_shipment_version = sv.instance_id
INNER JOIN "DatalakeStorage_Cleansed".gcss.shipment s 
    ON sv.fk_shipment = s.instance_id
INNER JOIN "DatalakeStorage_Cleansed".gcss.shipment_party sp 
    ON sr1.fk_shipment_version = sp.fk_shipment_version 
    AND sr1.fk_shipment_party_owner = sp.instance_id
INNER JOIN "DatalakeStorage_Cleansed".gcss.party_role_type prt 
    ON sp.fk_party_role_type = prt.instance_id
INNER JOIN party_references pr 
    ON sr1.fk_shipment_version = pr.fk_shipment_version 
    AND sr1.fk_shipment_party_owner = pr.fk_shipment_party_owner
ORDER BY sr1.bookno, prt.name, pr.partyref;