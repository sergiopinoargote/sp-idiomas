// Configuración pública de Supabase. La clave `anon` puede estar en el navegador: los
// permisos reales los imponen las políticas RLS de la base de datos.
// NUNCA pongas aquí la clave `service_role`.
// Con SUPABASE_ANON_KEY vacía la app funciona solo en modo invitado (sin cuentas).
// Biblioteca cliente: vendor/supabase.js = @supabase/supabase-js 2.119.0 (compilación UMD).
window.APP_CONFIG = {
  SUPABASE_URL: "https://ggcmeakozqbaqjnogpnu.supabase.co",
  SUPABASE_ANON_KEY: ""
};
