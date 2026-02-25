# Supabase Schema Setup

-- 1. Create a table for site configuration
CREATE TABLE site_config (
  id BIGINT PRIMARY KEY DEFAULT 1,
  logo_url TEXT,
  hero_type TEXT DEFAULT 'image', -- 'image' or 'video'
  hero_media_url TEXT,
  hero_cta_label TEXT DEFAULT 'Shop Now',
  hero_cta_color TEXT DEFAULT '#ffffff',
  hero_cta_url TEXT DEFAULT '#',
  store_description TEXT,
  store_description_font TEXT DEFAULT 'Montserrat',
  store_description_color TEXT DEFAULT '#000000',
  bg_color TEXT DEFAULT '#ffffff',
  section_order JSONB DEFAULT '["hero", "top_products", "description", "discount_products"]'::jsonb,
  instagram_url TEXT,
  tiktok_url TEXT,
  footer_copyright TEXT,
  top_products_title TEXT DEFAULT 'Top Products',
  discount_products_title TEXT DEFAULT 'Special Offers',
  footer_text_color TEXT DEFAULT '#000000',
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Insert initial config
INSERT INTO site_config (id) VALUES (1) ON CONFLICT (id) DO NOTHING;

-- 2. Create a table for products
CREATE TABLE products (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  type TEXT NOT NULL, -- 'top' or 'discount'
  image_url TEXT,
  title TEXT,
  text_color TEXT DEFAULT '#000000',
  target_url TEXT DEFAULT '#',
  is_clickable BOOLEAN DEFAULT true,
  font_family TEXT DEFAULT 'Montserrat',
  display_order INT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 3. Set up Storage Buckets
-- Create a bucket named 'media' and make it public
-- (This is usually done in the Supabase UI, but here is the concept)
-- INSERT INTO storage.buckets (id, name, public) VALUES ('media', 'media', true);

-- 4. Enable Row Level Security (RLS)
ALTER TABLE site_config ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Allow public read access
CREATE POLICY "Public Read Site Config" ON site_config FOR SELECT USING (true);
CREATE POLICY "Public Read Products" ON products FOR SELECT USING (true);

-- Allow authenticated users (admin) to manage everything
CREATE POLICY "Admin Manage Site Config" ON site_config FOR ALL USING (auth.role() = 'authenticated');
CREATE POLICY "Admin Manage Products" ON products FOR ALL USING (auth.role() = 'authenticated');
