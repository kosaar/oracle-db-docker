-- Connect to the root container (CDB$ROOT)
ALTER SESSION SET CONTAINER = CDB$ROOT;

-- Create the PDB named 'etpta'
CREATE PLUGGABLE DATABASE etpta
  ADMIN USER pdbadmin IDENTIFIED BY "Admin123!"
  FILE_NAME_CONVERT = ('/opt/oracle/oradata/FREE/pdbseed/', '/opt/oracle/oradata/FREE/etpta/');

-- Open the newly created PDB
ALTER PLUGGABLE DATABASE etpta OPEN;

-- Switch session to the new PDB
ALTER SESSION SET CONTAINER = etpta;

-- Create a new user in the PDB (without the C## prefix)
CREATE USER dev IDENTIFIED BY "DEV_PW";

-- Grant necessary roles to the new user
GRANT CREATE SESSION, RESOURCE, DB_DEVELOPER_ROLE TO dev;

-- Create the tablespaces
CREATE TABLESPACE DATA DATAFILE '/opt/oracle/oradata/FREE/etpta/data01.dbf' SIZE 100M AUTOEXTEND ON;
CREATE TABLESPACE INVLIST DATAFILE '/opt/oracle/oradata/FREE/etpta/invlist01.dbf' SIZE 100M AUTOEXTEND ON;

-- Make DATA the default tablespace for the user
ALTER USER dev DEFAULT TABLESPACE DATA;