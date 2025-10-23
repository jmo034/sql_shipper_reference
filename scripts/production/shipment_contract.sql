SELECT DISTINCT
shipment_id,
contract_id 
FROM "DatalakeStorage_Curated".foundry.models."applied_line_item"
WHERE contract_id IN (
    '298417549' /* VZ 24*/
    ,'299024717' /* UY 24*/
    ,'299383642' /* US 24-25*/ 
    ,'299712445 ' /*US 25-26*/
    )
--AND shipment_id = 'JLABR566O2YJB'
-- WHERE customer = '332C3000149'

