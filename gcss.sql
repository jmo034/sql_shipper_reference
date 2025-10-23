/* example shared by John Sogaard from GCSS*/
select sr.reference_string as bookno,
prt.name,
ref.REFERENCE_STRING as partyref
from
gexpprod.shipment s,
gexpprod.SHIPMENT_VERSION sv,
gexpprod.SHIPMENT_PARTY sp,
gexpprod.PARTY_ROLE_TYPE prt,
gexpprod.SHIPMENT_REFERENCE sr,
gexpprod.shipment_reference ref
where sp.FK_SHIPMENT_VERSION = sv.INSTANCE_ID
  and sv.FK_SHIPMENT = s.INSTANCE_ID
  and sr.FK_SHIPMENT_VERSION = sv.INSTANCE_ID
  and sr.FK_ENTITY_TYPE_REFERENCE_TYPE = '1'
--  AND upper(substr(sr.REFERENCE_STRING,1,9)) = '223516940'
  and sp.fk_shipment_version = 'J5JR8N0612P3B'
--  and sp.FK_PARTY_ROLE_TYPE = '1'
  and sp.FK_PARTY_ROLE_TYPE = prt.INSTANCE_ID
  and ref.fk_shipment_version = sv.instance_id
  and ref.FK_SHIPMENT_PARTY_OWNER = sp.instance_id
