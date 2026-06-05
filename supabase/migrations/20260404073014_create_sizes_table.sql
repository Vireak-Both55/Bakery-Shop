CREATE TABLE IF NOT EXISTS public.sizes (
  size_id Serial PRIMARY KEY,
  size_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  size_name text,
  description text,
  created_at timestamp with time zone DEFAULT now()
);