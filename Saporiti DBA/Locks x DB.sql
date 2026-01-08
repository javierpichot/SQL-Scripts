select dm_tran_locks.request_session_id,

            dm_tran_locks.resource_database_id,

            db_name(dm_tran_locks.resource_database_id) as dbname,

            CASE

                  WHEN resource_type = 'object'

                        THEN object_name(dm_tran_locks.resource_associated_entity_id)

                  ELSE object_name(partitions.object_id)

            END as ObjectName,

            partitions.index_id,

            indexes.name as index_name,

            dm_tran_locks.resource_type,

            dm_tran_locks.resource_description,

            dm_tran_locks.resource_associated_entity_id,

            dm_tran_locks.request_mode,

            dm_tran_locks.request_status

from sys.dm_tran_locks

left join sys.partitions on partitions.hobt_id = dm_tran_locks.resource_associated_entity_id

join sys.indexes on indexes.object_id = partitions.object_id and indexes.index_id = partitions.index_id

where resource_associated_entity_id > 0

  and resource_database_id = db_id()

order by request_session_id, resource_associated_entity_id
