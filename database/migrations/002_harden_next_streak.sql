-- Endurece next_streak: fija su search_path (aviso "function_search_path_mutable" del revisor
-- de seguridad de Supabase). No cambia su comportamiento ni sus permisos.
ALTER FUNCTION public.next_streak(int, date, date) SET search_path = public, pg_temp;
