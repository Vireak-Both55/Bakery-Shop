CREATE TABLE IF NOT EXISTS public.baking_step (
  step_id Serial PRIMARY KEY,
  step_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  description text,
  created_at timestamp with time zone DEFAULT now()
);
