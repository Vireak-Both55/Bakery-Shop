CREATE TABLE IF NOT EXISTS public.roles (
  role_id Serial PRIMARY KEY,
  role_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  role_name text,
  description text,
  created_at timestamp with time zone DEFAULT now()
);