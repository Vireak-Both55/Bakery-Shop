-- CATEGORIES
-- ─────────────────────────────────────────
INSERT INTO public.categories (category_name, description) VALUES
  ('Cakes',     'Layered and celebration cakes'),
  ('Bread',     'Artisan and daily breads'),
  ('Pastries',  'Croissants, danishes, and puffs'),
  ('Cookies',   'Baked cookies and biscuits'),
  ('Cupcakes',  'Individual frosted cupcakes');

-- ─────────────────────────────────────────
-- LEVELS
-- ─────────────────────────────────────────
INSERT INTO public.levels (level_name, description) VALUES
  ('Beginner',      'Simple steps, basic tools'),
  ('Intermediate',  'Some baking experience needed'),
  ('Advanced',      'Complex techniques required');
  -- ─────────────────────────────────────────
-- DURATION
-- ─────────────────────────────────────────
INSERT INTO public.duration_in_min (duration_in_min, description) VALUES
  (30,  '30 minutes'),
  (60,  '1 hour'),
  (90,  '1.5 hours'),
  (120, '2 hours'),
  (180, '3 hours');

-- ─────────────────────────────────────────
-- FLAVORS
-- ─────────────────────────────────────────
INSERT INTO public.flavors (flavor_name, description) VALUES
  ('Chocolate',  'Rich dark or milk chocolate'),
  ('Vanilla',    'Classic sweet vanilla'),
  ('Strawberry', 'Fresh strawberry flavored'),
  ('Matcha',     'Japanese green tea flavor'),
  ('Caramel',    'Sweet buttery caramel');

-- ─────────────────────────────────────────
-- CUISINES
-- ─────────────────────────────────────────
INSERT INTO public.cuisines (cuisine_name, description) VALUES
 ('Baked',   'Cooked in an oven using dry heat'),
  ('Steamed', 'Cooked using steam heat method'),
  ('Fried',   'Deep or shallow fried in oil'),
  ('Raw',     'No heat required, chilled or set'),
  ('Grilled', 'Cooked over direct heat or flame');

-- ─────────────────────────────────────────
-- SIZES
-- ─────────────────────────────────────────
INSERT INTO public.sizes (size_name, description) VALUES
  ('Small',  'Serves 1-2 people'),
  ('Medium', 'Serves 4-6 people'),
  ('Large',  'Serves 8-12 people'),
  ('Slice',  'Single slice portion');

-- ─────────────────────────────────────────
-- PAYMENT TYPES
-- ─────────────────────────────────────────
INSERT INTO public.payment_types (payment_type_name, description) VALUES
  ('Cash',          'Pay with cash on delivery'),
  ('ABA Pay',       'ABA mobile banking'),
  ('Wing',          'Wing mobile payment'),
  ('Credit Card',   'Visa or Mastercard');
-- ─────────────────────────────────────────
-- CURRENCY
-- ─────────────────────────────────────────
  INSERT INTO public.currency_type (currency_name, description) VALUES
  ('USD', 'US Dollar'),
  ('KHR', 'Cambodian Riel');