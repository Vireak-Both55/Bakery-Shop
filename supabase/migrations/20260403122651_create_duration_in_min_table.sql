CREATE TABLE IF NOT EXISTS public.duration_in_min (
  duration_id Serial PRIMARY KEY,
  duration_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  duration_in_min integer,
  description text,
  created_at timestamp with time zone DEFAULT now()
);