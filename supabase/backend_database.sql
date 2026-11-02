-- ============================================================
-- HERAFE - Complete Supabase Schema
-- ============================================================

-- ============================================================
-- 0. EXTENSIONS
-- ============================================================
CREATE EXTENSION IF NOT EXISTS postgis SCHEMA extensions;

-- ============================================================
-- 1. ENUM TYPES
-- ============================================================

CREATE TYPE public.user_role AS ENUM ('customer', 'craftsman', 'admin');
CREATE TYPE public.verification_status AS ENUM ('unverified', 'pending', 'verified');
CREATE TYPE public.order_status AS ENUM ('pending', 'accepted', 'rejected', 'in_progress', 'completed', 'cancelled');
CREATE TYPE public.notification_type AS ENUM ('new_request', 'order_update', 'new_review');

-- ============================================================
-- 2. TABLES
-- ============================================================

CREATE TABLE public.profiles (
  id uuid NOT NULL,
  full_name text NOT NULL,
  phone text,
  whatsapp text,
  city text,
  role user_role DEFAULT 'customer'::user_role,
  avatar_url text,
  fcm_token text,
  is_active boolean DEFAULT true,
  updated_at timestamp with time zone DEFAULT now(),
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT profiles_pkey PRIMARY KEY (id),
  CONSTRAINT profiles_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id),
  CONSTRAINT profiles_city_fkey FOREIGN KEY (city) REFERENCES public.cities(name) ON UPDATE CASCADE
);

CREATE TABLE public.crafts (
  id integer NOT NULL DEFAULT nextval('crafts_id_seq'::regclass),
  name text NOT NULL UNIQUE,
  CONSTRAINT crafts_pkey PRIMARY KEY (id)
);

CREATE TABLE public.cities (
  id serial PRIMARY KEY,
  name text NOT NULL UNIQUE
);

-- Insert Syrian Cities
INSERT INTO public.cities (name) VALUES 
('دمشق'), ('حلب'), ('حمص'), ('اللاذقية'), ('حماة'), 
('طرطوس'), ('الرقة'), ('دير الزور'), ('السويداء'), 
('الحسكة'), ('درعا'), ('إدلب'), ('القنيطرة');

CREATE TABLE public.craftsman_profiles (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  user_id uuid UNIQUE,
  craft_id integer,
  bio text,
  location geography,
  price_starts numeric CHECK (price_starts >= 0),
  years_exp integer CHECK (years_exp >= 0),
  is_available boolean DEFAULT true,
  avg_rating numeric DEFAULT 0 CHECK (avg_rating >= 0 AND avg_rating <= 5),
  total_reviews integer DEFAULT 0,
  verification_status verification_status DEFAULT 'unverified'::verification_status,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT craftsman_profiles_pkey PRIMARY KEY (id),
  CONSTRAINT craftsman_profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.profiles(id),
  CONSTRAINT craftsman_profiles_craft_id_fkey FOREIGN KEY (craft_id) REFERENCES public.crafts(id)
);

CREATE TABLE public.portfolio_items (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  craftsman_id uuid,
  image_url text NOT NULL,
  description text,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT portfolio_items_pkey PRIMARY KEY (id),
  CONSTRAINT portfolio_items_craftsman_id_fkey FOREIGN KEY (craftsman_id) REFERENCES public.craftsman_profiles(id)
);

CREATE TABLE public.orders (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  customer_id uuid,
  craftsman_id uuid,
  title text,
  description text NOT NULL,
  customer_notes text,
  craftsman_notes text,
  scheduled_date timestamp with time zone,
  quoted_price numeric CHECK (quoted_price >= 0),
  final_price numeric CHECK (final_price >= 0),
  completion_date timestamp with time zone,
  status order_status NOT NULL DEFAULT 'pending'::order_status,
  service_type text,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT orders_pkey PRIMARY KEY (id),
  CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.profiles(id),
  CONSTRAINT orders_craftsman_id_fkey FOREIGN KEY (craftsman_id) REFERENCES public.craftsman_profiles(id)
);

CREATE TABLE public.reviews (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  craftsman_id uuid,
  customer_id uuid,
  rating integer CHECK (rating >= 1 AND rating <= 5),
  comment text,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT reviews_pkey PRIMARY KEY (id),
  CONSTRAINT reviews_craftsman_id_fkey FOREIGN KEY (craftsman_id) REFERENCES public.craftsman_profiles(id),
  CONSTRAINT reviews_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.profiles(id)
);

CREATE TABLE public.notifications (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  user_id uuid,
  type notification_type NOT NULL,
  title text,
  body text,
  is_read boolean DEFAULT false,
  created_at timestamp with time zone DEFAULT now(),
  CONSTRAINT notifications_pkey PRIMARY KEY (id),
  CONSTRAINT notifications_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.profiles(id)
);

-- ============================================================
-- 3. STORAGE BUCKETS
-- ============================================================

INSERT INTO storage.buckets (id, name, public) VALUES ('avatars', 'avatars', true);
INSERT INTO storage.buckets (id, name, public) VALUES ('portfolios', 'portfolios', true);

-- ============================================================
-- 4. FUNCTIONS
-- ============================================================

-- 4.1 Handle New User (trigger function)
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, pg_catalog
AS $$
BEGIN
  INSERT INTO public.profiles (id, full_name, phone, role, avatar_url, city)
  VALUES (
    new.id,
    COALESCE(new.raw_user_meta_data->>'full_name', new.raw_user_meta_data->>'name', ''),
    new.raw_user_meta_data->>'phone',
    COALESCE(new.raw_user_meta_data->>'role', 'customer')::public.user_role,
    COALESCE(new.raw_user_meta_data->>'avatar_url', new.raw_user_meta_data->>'picture', ''),
    new.raw_user_meta_data->>'city'
  );
  RETURN new;
END;
$$;

-- 4.2 Notify New Order
CREATE OR REPLACE FUNCTION public.notify_new_order()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  INSERT INTO public.notifications (user_id, type, title, body)
  VALUES (
    (SELECT user_id FROM craftsman_profiles WHERE id = NEW.craftsman_id),
    'new_request'::notification_type,
    'طلب خدمة جديد',
    COALESCE(NEW.title, 'لديك طلب خدمة جديد')
  );
  RETURN NEW;
END;
$$;

-- 4.3 Notify Order Status Update
CREATE OR REPLACE FUNCTION public.notify_order_status()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  craftsman_user_id uuid;
BEGIN
  IF (OLD.status IS DISTINCT FROM NEW.status) THEN
    SELECT user_id
    INTO craftsman_user_id
    FROM public.craftsman_profiles
    WHERE id = NEW.craftsman_id;

    IF (NEW.status = 'accepted') THEN
      IF NEW.customer_id IS NOT NULL THEN
        INSERT INTO public.notifications (user_id, type, title, body)
        VALUES (
          NEW.customer_id,
          'order_update'::notification_type,
          'عرض سعر جديد',
          'قام الحرفي بإرسال عرض السعر. يرجى الموافقة لبدء العمل'
        );
      END IF;
    ELSIF (NEW.status = 'rejected') THEN
      IF NEW.customer_id IS NOT NULL THEN
        INSERT INTO public.notifications (user_id, type, title, body)
        VALUES (
          NEW.customer_id,
          'order_update'::notification_type,
          'تحديث في حالة الطلب',
          'نعتذر، تم رفض طلبك من قبل الحرفي'
        );
      END IF;
    ELSIF (NEW.status = 'in_progress') THEN
      IF craftsman_user_id IS NOT NULL THEN
        INSERT INTO public.notifications (user_id, type, title, body)
        VALUES (
          craftsman_user_id,
          'order_update'::notification_type,
          'بدء تنفيذ الطلب',
          'وافق الزبون على عرض السعر وبدأ تنفيذ الطلب'
        );
      END IF;
    ELSIF (NEW.status = 'completed') THEN
      IF NEW.customer_id IS NOT NULL THEN
        INSERT INTO public.notifications (user_id, type, title, body)
        VALUES (
          NEW.customer_id,
          'order_update'::notification_type,
          'تم إنهاء العمل',
          'تم إنهاء العمل، يمكنك التقييم الآن'
        );
      END IF;
    ELSIF (NEW.status = 'cancelled') THEN
      IF craftsman_user_id IS NOT NULL THEN
        INSERT INTO public.notifications (user_id, type, title, body)
        VALUES (
          craftsman_user_id,
          'order_update'::notification_type,
          'إلغاء طلب',
          'قام الزبون بإلغاء الطلب'
        );
      END IF;
    ELSE
      IF NEW.customer_id IS NOT NULL THEN
        INSERT INTO public.notifications (user_id, type, title, body)
        VALUES (
          NEW.customer_id,
          'order_update'::notification_type,
          'تحديث في حالة الطلب',
          'تغيرت حالة طلبك'
        );
      END IF;
    END IF;
  END IF;
  RETURN NEW;
END;
$$;

-- 4.4 Enforce Order Approval Flow
CREATE OR REPLACE FUNCTION public.enforce_orders_approval_flow()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  current_uid uuid := auth.uid();
  current_role text := current_setting('request.jwt.claim.role', true);
  is_craftsman_owner boolean := false;
  is_customer_owner boolean := false;
BEGIN
  IF TG_OP <> 'UPDATE' THEN
    RETURN NEW;
  END IF;

  -- Service role / internal operations bypass workflow checks.
  IF current_role = 'service_role' OR current_uid IS NULL THEN
    RETURN NEW;
  END IF;

  -- orders.craftsman_id points to craftsman_profiles.id, not auth.uid().
  is_craftsman_owner := EXISTS (
    SELECT 1
    FROM public.craftsman_profiles cp
    WHERE cp.id = NEW.craftsman_id
      AND cp.user_id = current_uid
  );

  is_customer_owner := NEW.customer_id = current_uid;

  IF NEW.status IS DISTINCT FROM OLD.status THEN
    IF OLD.status = 'pending' AND NEW.status = 'accepted' THEN
      IF NOT is_craftsman_owner THEN
        RAISE EXCEPTION 'only assigned craftsman can accept and send quote';
      END IF;
      IF NEW.quoted_price IS NULL OR NEW.quoted_price <= 0 THEN
        RAISE EXCEPTION 'accepted status requires a positive quoted_price';
      END IF;
      RETURN NEW;
    END IF;

    IF OLD.status = 'pending' AND NEW.status = 'rejected' THEN
      IF NOT is_craftsman_owner THEN
        RAISE EXCEPTION 'only assigned craftsman can reject order';
      END IF;
      RETURN NEW;
    END IF;

    IF OLD.status = 'accepted' AND NEW.status = 'in_progress' THEN
      IF NOT is_customer_owner THEN
        RAISE EXCEPTION 'only customer can approve quote and start work';
      END IF;
      IF NEW.quoted_price IS NULL OR NEW.quoted_price <= 0 THEN
        RAISE EXCEPTION 'cannot start work without a valid quoted_price';
      END IF;
      RETURN NEW;
    END IF;

    IF OLD.status = 'in_progress' AND NEW.status = 'completed' THEN
      IF NOT is_craftsman_owner THEN
        RAISE EXCEPTION 'only assigned craftsman can complete work';
      END IF;
      IF NEW.final_price IS NULL OR NEW.final_price <= 0 THEN
        RAISE EXCEPTION 'completed status requires a positive final_price';
      END IF;
      RETURN NEW;
    END IF;

    IF OLD.status IN ('pending', 'accepted') AND NEW.status = 'cancelled' THEN
      IF NOT is_customer_owner THEN
        RAISE EXCEPTION 'only customer can cancel order before work starts';
      END IF;
      RETURN NEW;
    END IF;

    RAISE EXCEPTION 'invalid order status transition: % -> %', OLD.status, NEW.status;
  END IF;

  -- No status transition; allow update under existing RLS rules.
  RETURN NEW;
END;
$$;

-- 4.5 Update Craftsman Rating
CREATE OR REPLACE FUNCTION public.update_craftsman_rating()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  UPDATE craftsman_profiles
  SET
    avg_rating    = COALESCE((
      SELECT ROUND(AVG(rating)::numeric, 1)
      FROM reviews
      WHERE craftsman_id = COALESCE(NEW.craftsman_id, OLD.craftsman_id)
    ), 0),
    total_reviews = COALESCE((
      SELECT COUNT(*)
      FROM reviews
      WHERE craftsman_id = COALESCE(NEW.craftsman_id, OLD.craftsman_id)
    ), 0)
  WHERE id = COALESCE(NEW.craftsman_id, OLD.craftsman_id);
  RETURN NULL;
END;
$$;

-- 4.6 Notify New Review
CREATE OR REPLACE FUNCTION public.notify_new_review()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  INSERT INTO public.notifications (user_id, type, title, body)
  VALUES (
    (SELECT user_id FROM craftsman_profiles WHERE id = NEW.craftsman_id),
    'new_review'::notification_type,
    'تقييم جديد',
    'قام أحد الزبائن بتقييمك'
  );
  RETURN NEW;
END;
$$;

-- 4.7 Update updated_at timestamp
CREATE OR REPLACE FUNCTION public.update_updated_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

-- ============================================================
-- 5. TRIGGERS
-- ============================================================

-- 5.1 Auto-create profile on signup
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

-- 5.2 Notify craftsman on new order
CREATE TRIGGER on_new_order
  AFTER INSERT ON public.orders
  FOR EACH ROW
  EXECUTE FUNCTION public.notify_new_order();

-- 5.3 Notify customer on order status change
CREATE TRIGGER on_order_status_change
  AFTER UPDATE ON public.orders
  FOR EACH ROW
  EXECUTE FUNCTION public.notify_order_status();

-- 5.4 Enforce order approval flow
CREATE TRIGGER trg_enforce_orders_approval_flow
  BEFORE UPDATE ON public.orders
  FOR EACH ROW
  EXECUTE FUNCTION public.enforce_orders_approval_flow();

-- 5.5 Update orders.updated_at
CREATE TRIGGER set_updated_at
  BEFORE UPDATE ON public.orders
  FOR EACH ROW
  EXECUTE FUNCTION public.update_updated_at();

-- 5.6 Update rating on new review
CREATE TRIGGER on_review_insert
  AFTER INSERT ON public.reviews
  FOR EACH ROW
  EXECUTE FUNCTION public.update_craftsman_rating();

-- 5.7 Update rating on review update
CREATE TRIGGER on_review_update
  AFTER UPDATE ON public.reviews
  FOR EACH ROW
  EXECUTE FUNCTION public.update_craftsman_rating();

-- 5.8 Update rating on review delete
CREATE TRIGGER on_review_delete
  AFTER DELETE ON public.reviews
  FOR EACH ROW
  EXECUTE FUNCTION public.update_craftsman_rating();

-- 5.9 Notify craftsman on new review
CREATE TRIGGER on_new_review_notify
  AFTER INSERT ON public.reviews
  FOR EACH ROW
  EXECUTE FUNCTION public.notify_new_review();

-- ============================================================
-- 6. ROW LEVEL SECURITY (RLS)
-- ============================================================

ALTER TABLE public.profiles           ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.crafts             ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cities             ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.craftsman_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.portfolio_items    ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.orders             ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.reviews            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notifications      ENABLE ROW LEVEL SECURITY;

-- ---- profiles ----
CREATE POLICY "profiles: public read"
  ON public.profiles FOR SELECT USING (true);

CREATE POLICY "profiles: insert own"
  ON public.profiles FOR INSERT WITH CHECK (auth.uid() = id);

CREATE POLICY "profiles: update own"
  ON public.profiles FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "profiles: admin update any"
  ON public.profiles FOR UPDATE
  USING (EXISTS (
    SELECT 1 FROM profiles p WHERE p.id = auth.uid() AND p.role = 'admin'::user_role
  ));

CREATE POLICY "profiles: admin delete any"
  ON public.profiles FOR DELETE
  USING (EXISTS (
    SELECT 1 FROM profiles p WHERE p.id = auth.uid() AND p.role = 'admin'::user_role
  ));

-- ---- crafts ----
CREATE POLICY "crafts: public read"
  ON public.crafts FOR SELECT USING (true);

CREATE POLICY "crafts: admin write"
  ON public.crafts FOR ALL
  USING (EXISTS (
    SELECT 1 FROM profiles WHERE profiles.id = auth.uid() AND profiles.role = 'admin'::user_role
  ));

-- ---- cities ----
CREATE POLICY "cities: public read"
  ON public.cities FOR SELECT USING (true);

CREATE POLICY "cities: admin write"
  ON public.cities FOR ALL
  USING (EXISTS (
    SELECT 1 FROM profiles WHERE profiles.id = auth.uid() AND profiles.role = 'admin'::user_role
  ));

-- ---- craftsman_profiles ----
CREATE POLICY "craftsman_profiles: public read"
  ON public.craftsman_profiles FOR SELECT USING (true);

CREATE POLICY "craftsman_profiles: insert own"
  ON public.craftsman_profiles FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "craftsman_profiles: update own"
  ON public.craftsman_profiles FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "craftsman_profiles: admin update any"
  ON public.craftsman_profiles FOR UPDATE
  USING (EXISTS (
    SELECT 1 FROM profiles WHERE profiles.id = auth.uid() AND profiles.role = 'admin'::user_role
  ));

CREATE POLICY "craftsman_profiles: admin delete any"
  ON public.craftsman_profiles FOR DELETE
  USING (EXISTS (
    SELECT 1 FROM profiles WHERE profiles.id = auth.uid() AND profiles.role = 'admin'::user_role
  ));

-- ---- portfolio_items ----
CREATE POLICY "portfolio_items: public read"
  ON public.portfolio_items FOR SELECT USING (true);

CREATE POLICY "portfolio_items: insert own"
  ON public.portfolio_items FOR INSERT
  WITH CHECK (auth.uid() = (
    SELECT craftsman_profiles.user_id FROM craftsman_profiles
    WHERE craftsman_profiles.id = portfolio_items.craftsman_id
  ));

CREATE POLICY "portfolio_items: delete own"
  ON public.portfolio_items FOR DELETE
  USING (auth.uid() = (
    SELECT craftsman_profiles.user_id FROM craftsman_profiles
    WHERE craftsman_profiles.id = portfolio_items.craftsman_id
  ));

-- ---- orders ----
CREATE POLICY "orders: customer insert"
  ON public.orders FOR INSERT WITH CHECK (auth.uid() = customer_id);

CREATE POLICY "orders: select own"
  ON public.orders FOR SELECT
  USING (
    auth.uid() = customer_id OR
    auth.uid() = (SELECT craftsman_profiles.user_id FROM craftsman_profiles WHERE craftsman_profiles.id = orders.craftsman_id)
  );

CREATE POLICY "orders: update by parties"
  ON public.orders FOR UPDATE
  USING (
    auth.uid() = customer_id OR
    auth.uid() = (SELECT craftsman_profiles.user_id FROM craftsman_profiles WHERE craftsman_profiles.id = orders.craftsman_id)
  );

CREATE POLICY "orders: admin read all"
  ON public.orders FOR SELECT
  USING (EXISTS (
    SELECT 1 FROM profiles WHERE profiles.id = auth.uid() AND profiles.role = 'admin'::user_role
  ));

-- ---- reviews ----
CREATE POLICY "reviews: public read"
  ON public.reviews FOR SELECT USING (true);

CREATE POLICY "reviews: customer insert"
  ON public.reviews FOR INSERT WITH CHECK (auth.uid() = customer_id);

CREATE POLICY "reviews: customer delete own"
  ON public.reviews FOR DELETE USING (auth.uid() = customer_id);

-- ---- notifications ----
CREATE POLICY "notifications: select own"
  ON public.notifications FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "notifications: update own"
  ON public.notifications FOR UPDATE USING (auth.uid() = user_id);

-- ============================================================
-- 7. STORAGE POLICIES
-- ============================================================

-- Public read access for avatars and portfolios
CREATE POLICY "Public Access" 
ON storage.objects FOR SELECT USING (bucket_id IN ('avatars', 'portfolios'));

-- Authenticated users can upload images
CREATE POLICY "Authenticated Users can Upload" 
ON storage.objects FOR INSERT WITH CHECK (auth.role() = 'authenticated');
  -- سياسة قراءة الصور (متاحة للجميع)
CREATE POLICY "Public Access" 
ON storage.objects FOR SELECT USING (bucket_id IN ('avatars', 'portfolios'));

-- سياسة رفع الصور (للمسجلين فقط)
CREATE POLICY "Authenticated Users can Upload" 
ON storage.objects FOR INSERT WITH CHECK (auth.role() = 'authenticated');

CREATE OR REPLACE FUNCTION get_craftsman_analytics(p_craftsman_id UUID)
RETURNS JSON AS $$
DECLARE
    -- متغيرات الحسابات
    total_earnings NUMERIC;
    last_month_earnings NUMERIC;
    growth_rate NUMERIC;
    total_orders_count INT;
    completed_orders_count INT;
    completion_rate NUMERIC;
    repeat_customers_count INT;
    total_unique_customers INT;
    loyalty_rate NUMERIC;
    pending_revenue NUMERIC;
    daily_stats JSON;
BEGIN
    -- 1. حساب إجمالي أرباح الشهر الحالي
    SELECT COALESCE(SUM(final_price), 0) INTO total_earnings
    FROM public.orders
    WHERE craftsman_id = p_craftsman_id 
      AND status = 'completed'
      AND completion_date >= date_trunc('month', now());

    -- 2. حساب أرباح الشهر الماضي للمقارنة (النمو)
    SELECT COALESCE(SUM(final_price), 0) INTO last_month_earnings
    FROM public.orders
    WHERE craftsman_id = p_craftsman_id 
      AND status = 'completed'
      AND completion_date >= date_trunc('month', now() - interval '1 month')
      AND completion_date < date_trunc('month', now());

    -- 3. حساب نسبة النمو
    IF last_month_earnings > 0 THEN
        growth_rate := ROUND(((total_earnings - last_month_earnings) / last_month_earnings) * 100, 1);
    ELSE
        growth_rate := 100; -- إذا كان الشهر الماضي 0 وهذا الشهر فيه أرباح، النمو 100%
    END IF;

    -- 4. حساب معدل إكمال الطلبات
    SELECT COUNT(*) INTO total_orders_count FROM public.orders WHERE craftsman_id = p_craftsman_id;
    SELECT COUNT(*) INTO completed_orders_count FROM public.orders WHERE craftsman_id = p_craftsman_id AND status = 'completed';
    
    IF total_orders_count > 0 THEN
        completion_rate := ROUND((completed_orders_count::NUMERIC / total_orders_count::NUMERIC) * 100, 1);
    ELSE
        completion_rate := 0;
    END IF;

    -- 5. حساب ولاء الزبائن (كم زبون طلب أكثر من مرة)
    WITH customer_counts AS (
        SELECT customer_id, COUNT(*) as order_count
        FROM public.orders
        WHERE craftsman_id = p_craftsman_id
        GROUP BY customer_id
    )
    SELECT 
        COUNT(*) FILTER (WHERE order_count > 1), 
        COUNT(*) 
    INTO repeat_customers_count, total_unique_customers
    FROM customer_counts;

    IF total_unique_customers > 0 THEN
        loyalty_rate := ROUND((repeat_customers_count::NUMERIC / total_unique_customers::NUMERIC) * 100, 1);
    ELSE
        loyalty_rate := 0;
    END IF;

    -- 6. حساب الأرباح المتوقعة (طلبات قيد التنفيذ أو مقبولة)
    SELECT COALESCE(SUM(quoted_price), 0) INTO pending_revenue
    FROM public.orders
    WHERE craftsman_id = p_craftsman_id 
      AND status IN ('accepted', 'in_progress');

    -- 7. تجميع بيانات الرسم البياني (آخر 7 أيام)
    SELECT json_agg(t) INTO daily_stats
    FROM (
        SELECT 
            to_char(d, 'YYYY-MM-DD') as date,
            COALESCE(SUM(o.final_price), 0) as amount
        FROM generate_series(now() - interval '6 days', now(), interval '1 day') d
        LEFT JOIN public.orders o ON date_trunc('day', o.completion_date) = date_trunc('day', d)
                                 AND o.craftsman_id = p_craftsman_id
                                 AND o.status = 'completed'
        GROUP BY d
        ORDER BY d
    ) t;

    -- العودة بالنتيجة كـ JSON واحد منظم
    RETURN json_build_object(
        'total_earnings', total_earnings,
        'growth_rate', growth_rate,
        'completion_rate', completion_rate,
        'loyalty_rate', loyalty_rate,
        'pending_revenue', pending_revenue,
        'daily_chart_data', daily_stats
    );
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;