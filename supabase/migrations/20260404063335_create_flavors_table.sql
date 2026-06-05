CREATE TABLE IF NOT EXISTS public.flavors (
  flavor_id Serial PRIMARY KEY,
  flavor_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  flavor_name text,
  description text,
  created_at timestamp with time zone DEFAULT now()
);