I've reviewed the utPLSQL documentation and opted to set it up without the DDL trigger. Since we don't have a large number of database objects, the minor runtime overhead is negligible and works well for our setup.​

Create a new tablespace utp3_tablespace to be used for utplsql storage  maxsize 2G is enough
Download utPLSQL.zip from https://github.com/utPLSQL/utPLSQL/releases and extract it.
Navigate to the source folder: cd source
Run the headless installer as SYSDBA (required to grant DBMS_LOCK and DBMS_CRYPTO):
#    Parameters:
#      gfa_utp3        -> Dedicated schema to be created for utPLSQL
#      <password>      -> Password for the new schema gfa_utp3
#      utp3_tablespace -> Default tablespace for profiler and utPLSQL cache storage

sqlplus sys/<sys_password>@<db_connection> as sysdba @install_headless.sql gfa_utp3 <password> utp3_tablespace
