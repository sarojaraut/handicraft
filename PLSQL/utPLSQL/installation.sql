Download utPLSQL.zip from https://github.com/utPLSQL/utPLSQL/releases and extract it.
Navigate to the source folder:
cd source
Run the headless installer as SYSDBA (required to grant DBMS_LOCK and DBMS_CRYPTO):
-- Script Parameters:
--  gfa_utp3         -> Dedicated schema to be created for utPLSQL
--  utp3password     -> Password for the new gfa_utp3 schema
--  utp3_tablespace  -> Default tablespace for profiler and utPLSQL cache storage
sqlplus sys/<sys_password>@<db_connection> as sysdba @install_headless.sql gfa_utp3 utp3password utp3_tablespace
