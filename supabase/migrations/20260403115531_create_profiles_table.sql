CREATE TABLE IF NOT EXISTS public.profiles (
    id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    username text,
    role_id integer REFERENCES public.roles(role_id) ON DELETE SET NULL,
    phone_number text,
    profile_image text,
    location text,
    created_at timestamp with time zone DEFAULT now()
);