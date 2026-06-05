CREATE TABLE IF NOT EXISTS public.cuisines (
  cuisine_id Serial PRIMARY KEY,
  cuisine_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  cuisine_name text,
  description text,
  created_at timestamp with time zone DEFAULT now()
);