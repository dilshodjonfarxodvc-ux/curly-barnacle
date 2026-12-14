CREATE TABLE IF NOT EXISTS public.bookings (
  key text PRIMARY KEY,
  hall text NOT NULL,
  date date NOT NULL,
  start_hour int,
  hours int NOT NULL DEFAULT 0,
  name text NOT NULL,
  phone text NOT NULL,
  guests int NOT NULL DEFAULT 0,
  total bigint NOT NULL DEFAULT 0,
  text text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT ALL ON public.bookings TO service_role;
ALTER TABLE public.bookings ENABLE ROW LEVEL SECURITY;
CREATE INDEX IF NOT EXISTS bookings_hall_date_idx ON public.bookings (hall, date);

CREATE TABLE IF NOT EXISTS public.reviews (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name text NOT NULL,
  rating int NOT NULL CHECK (rating BETWEEN 1 AND 5),
  text text NOT NULL,
  approved boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT ALL ON public.reviews TO service_role;
ALTER TABLE public.reviews ENABLE ROW LEVEL SECURITY;
