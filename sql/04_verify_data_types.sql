SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'products'
  AND column_name IN (
      'product_name_lenght',
      'product_description_lenght',
      'product_photos_qty'
  )
ORDER BY column_name;