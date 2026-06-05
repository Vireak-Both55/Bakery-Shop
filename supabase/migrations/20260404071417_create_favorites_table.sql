CREATE TABLE IF NOT EXISTS public.favorites (
  favorite_id Serial PRIMARY KEY,
  favorite_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  id uuid text REFERENCES auth.users(id) ON DELETE CASCADE,
  food_recipe_id integer REFERENCES public.food_recipe(food_recipe_id) ON DELETE CASCADE,
  created_at timestamp with time zone DEFAULT now()
);