CREATE TABLE IF NOT EXISTS public.foods (
  food_id Serial PRIMARY KEY,
  food_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  food_recipe_id integer REFERENCES public.food_recipe(food_recipe_id) ON DELETE CASCADE,
  size_id integer REFERENCES public.sizes(size_id) ON DELETE SET NULL,
  currency_id integer REFERENCES public.currency_type(currency_id) ON DELETE SET NULL,
  amount numeric(10, 2),
  bake_date date,
  created_at timestamp with time zone DEFAULT now()
);