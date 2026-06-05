CREATE TABLE IF NOT EXISTS public.purches_orders (
  order_id Serial PRIMARY KEY,
  order_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  id uuid text REFERENCES auth.users(id) ON DELETE CASCADE,
  food_id integer REFERENCES public.foods(food_id) ON DELETE CASCADE,
  quantity integer,
  total_price numeric(10, 2),
  order_date timestamp with time zone DEFAULT now(),
  payment_type_id integer REFERENCES public.payment_types(payment_type_id) ON DELETE SET NULL,
  created_at timestamp with time zone DEFAULT now()
);