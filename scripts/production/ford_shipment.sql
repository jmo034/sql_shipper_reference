/* TEST ford_shipment */
/* shipments based on contract and start date*/ 
/*join with contract*/
SELECT DISTINCT 
/** booking references **/
SHIP.shipment_id
, SHIP.booking_number
, CONTRACT.contract_id
FROM "DatalakeStorage_Curated".foundry.models.shipment as SHIP
/* left join with contract*/
LEFT JOIN "DatalakeStorage_Curated".foundry.models."applied_line_item" as CONTRACT
ON SHIP.shipment_id = CONTRACT.shipment_id
/* filter per concern code */
WHERE SHIP.shipment_status  IN ('Active' , 'Commpleted')
AND SHIP.transport_start_date >= '2025-01-01'
--AND SHIP.contractual_customer_concern_code = '***00264'
/* contract */
AND CONTRACT.contract_id = '299712445'
/* booking number*/
AND SHIP.booking_number = '253598809'