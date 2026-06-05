CREATE TABLE IF NOT EXISTS public.categories (
  category_id Serial PRIMARY KEY,
  category_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  category_name text,
  description text,
  created_at timestamp with time zone DEFAULT now()
);