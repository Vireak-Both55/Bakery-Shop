CREATE TABLE IF NOT EXISTS public.levels (
  level_id Serial PRIMARY KEY,
  level_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  level_name text,
  description text,
  created_at timestamp with time zone DEFAULT now()
);