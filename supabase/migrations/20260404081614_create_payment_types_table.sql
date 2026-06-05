CREATE TABLE IF NOT EXISTS public.payment_types (
  payment_type_id Serial PRIMARY KEY,
  payment_type_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  payment_type_name text,
  description text,
  created_at timestamp with time zone DEFAULT now()
);