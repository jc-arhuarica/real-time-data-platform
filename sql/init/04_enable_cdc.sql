USE RetailDB;
GO

EXEC sys.sp_cdc_enable_db;
GO

EXEC sys.sp_cdc_enable_table
    @source_schema='sales',
    @source_name='Customer',
    @role_name=NULL,
    @supports_net_changes=1;
GO

EXEC sys.sp_cdc_enable_table
    @source_schema='sales',
    @source_name='Product',
    @role_name=NULL,
    @supports_net_changes=1;
GO

EXEC sys.sp_cdc_enable_table
    @source_schema='sales',
    @source_name='Orders',
    @role_name=NULL,
    @supports_net_changes=1;
GO

EXEC sys.sp_cdc_enable_table
    @source_schema='sales',
    @source_name='OrderItem',
    @role_name=NULL,
    @supports_net_changes=1;
GO