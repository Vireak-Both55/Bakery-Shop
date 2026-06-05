CREATE TABLE IF NOT EXISTS public.food_recipe (
  food_recipe_id Serial PRIMARY KEY,
  recipe_uuid uuid DEFAULT gen_random_uuid() UNIQUE,
  id uuid text REFERENCES auth.users(id) ON DELETE CASCADE,
  category_id integer REFERENCES public.categories(category_id) ON DELETE CASCADE,
  level_id integer REFERENCES public.levels(level_id) ON DELETE SET NULL ON UPDATE CASCADE,
  duration_id integer REFERENCES public.duration_in_min(duration_id) ON DELETE CASCADE,
  flavor_id integer REFERENCES public.flavors(flavor_id) ON DELETE SET NULL ON UPDATE CASCADE,
  cuisine_id integer REFERENCES public.cuisines(cuisine_id) ON DELETE SET NULL ON UPDATE CASCADE,
  cooking_step_id integer REFERENCES public.baking_step(step_id) ON DELETE CASCADE,
  ingredient_id integer REFERENCES public.ingredients(ingredient_id) ON DELETE CASCADE,
  food_name text,
  food_image text,
  created_at timestamp with time zone DEFAULT now()
);