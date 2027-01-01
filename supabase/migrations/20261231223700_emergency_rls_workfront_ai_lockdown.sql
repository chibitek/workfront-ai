-- Emergency RLS lockdown for workfront-ai (trhvgpkqftwgsyksbbms)
-- Enables RLS on all 5 tables; service_role retains full access; anon & outsider authenticated denied.
ALTER TABLE public."chat_messages" ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "service_role_all_chat_messages" ON public."chat_messages";
CREATE POLICY "service_role_all_chat_messages" ON public."chat_messages" FOR ALL TO service_role USING (true) WITH CHECK (true);
ALTER TABLE public."chat_sessions" ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "service_role_all_chat_sessions" ON public."chat_sessions";
CREATE POLICY "service_role_all_chat_sessions" ON public."chat_sessions" FOR ALL TO service_role USING (true) WITH CHECK (true);
ALTER TABLE public."knowledge_base" ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "service_role_all_knowledge_base" ON public."knowledge_base";
CREATE POLICY "service_role_all_knowledge_base" ON public."knowledge_base" FOR ALL TO service_role USING (true) WITH CHECK (true);
ALTER TABLE public."knowledge_base_external" ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "service_role_all_knowledge_base_external" ON public."knowledge_base_external";
CREATE POLICY "service_role_all_knowledge_base_external" ON public."knowledge_base_external" FOR ALL TO service_role USING (true) WITH CHECK (true);
ALTER TABLE public."knowledge_base_threads" ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "service_role_all_knowledge_base_threads" ON public."knowledge_base_threads";
CREATE POLICY "service_role_all_knowledge_base_threads" ON public."knowledge_base_threads" FOR ALL TO service_role USING (true) WITH CHECK (true);
