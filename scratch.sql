/* sp */
SELECT *  
FROM "DatalakeStorage_Cleansed".gcss."shipment_party" as sp
WHERE sp.fk_shipment_version = 'J5JR8N0612P3B' // hit multiple, works shipment_id


/* sv */
SELECT * 
FROM "DatalakeStorage_Cleansed".gcss."shipment_version" as sv
WHERE sv.instance_id IN (
    '9QGPVHXH42XJB',
    '8Y0DWXYN22P3B', 
    'BJUAN2YN22ALB',
    'VUCB9N0612P3B',
    'O1BON2YN22DLB',
    'KWBPEO0612P3B',
    'XEZJEO0612P3B',
    'CG0EXUIU42ALB',
    'GL6DXUIU42ALB',
    'QHMTAYLV32UJB',
    '9NHQSYLV32CLB',
    '6O0CFO0612P3B',
    '9DLA9N0612P3B'
) // all instance_ids from J5JR8N0612P3B shipment_party records