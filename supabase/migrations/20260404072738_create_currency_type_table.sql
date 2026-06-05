CREATE TABLE IF NOT EXISTS public.currency_type (
  currency_id Serial PRIMARY KEY,
  currency_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  currency_name text,
  description text,
  created_at timestamp with time zone DEFAULT now()
);