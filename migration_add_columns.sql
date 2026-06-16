-- ============================================================
-- МИГРАЦИЯ: добавить недостающие поля в products и services
-- Запустить в Supabase → SQL Editor
-- ============================================================

-- PRODUCTS: добавляем колонки если их нет
ALTER TABLE public.products
  ADD COLUMN IF NOT EXISTS features    jsonb DEFAULT '[]'::jsonb,
  ADD COLUMN IF NOT EXISTS benefits    jsonb DEFAULT '[]'::jsonb,
  ADD COLUMN IF NOT EXISTS "extraBlocks" jsonb DEFAULT '[]'::jsonb;

-- SERVICES: добавляем колонки если их нет
ALTER TABLE public.services
  ADD COLUMN IF NOT EXISTS "keyPoints"   jsonb DEFAULT '[]'::jsonb,
  ADD COLUMN IF NOT EXISTS benefits      jsonb DEFAULT '[]'::jsonb,
  ADD COLUMN IF NOT EXISTS "extraBlocks" jsonb DEFAULT '[]'::jsonb,
  ADD COLUMN IF NOT EXISTS status        text  DEFAULT 'Доступно';
