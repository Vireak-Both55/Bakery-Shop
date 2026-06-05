CREATE TABLE IF NOT EXISTS public.ingredients (
  ingredient_id Serial PRIMARY KEY,
  ingredient_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  ingredient_name text,
  price numeric,
  quantity integer,
  description text,
  created_at timestamp with time zone DEFAULT now()
);