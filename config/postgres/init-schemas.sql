CREATE SCHEMA IF NOT EXISTS auth_schema;
CREATE SCHEMA IF NOT EXISTS catalog_schema;
CREATE SCHEMA IF NOT EXISTS user_schema;
CREATE SCHEMA IF NOT EXISTS order_schema;
CREATE SCHEMA IF NOT EXISTS recommendation_schema;

GRANT ALL PRIVILEGES ON SCHEMA auth_schema TO techstore;
GRANT ALL PRIVILEGES ON SCHEMA catalog_schema TO techstore;
GRANT ALL PRIVILEGES ON SCHEMA user_schema TO techstore;
GRANT ALL PRIVILEGES ON SCHEMA order_schema TO techstore;
GRANT ALL PRIVILEGES ON SCHEMA recommendation_schema TO techstore;

DO $$
BEGIN
    RAISE NOTICE 'All schemas created successfully';
END $$;