// Inicializa una sola instancia de Supabase para toda la aplicación.
(() => {
  const config = window.LAMESA_CONFIG;

  if (!window.supabase || typeof window.supabase.createClient !== 'function') {
    window.LAMESA_SUPABASE_ERROR = 'No se cargó la biblioteca de Supabase. Comprueba tu conexión a Internet o que el CDN de jsDelivr no esté bloqueado.';
    console.error(window.LAMESA_SUPABASE_ERROR);
    return;
  }

  if (!config || !config.SUPABASE_URL || !config.SUPABASE_ANON_KEY || config.SUPABASE_ANON_KEY === 'PEGA_AQUI_TU_PUBLISHABLE_KEY') {
    window.LAMESA_SUPABASE_ERROR = 'Falta configurar la Publishable key en js/config.js.';
    console.error(window.LAMESA_SUPABASE_ERROR);
    return;
  }

  const key = config.SUPABASE_ANON_KEY.trim();
  const isPublishableKey = key.startsWith('sb_publishable_');
  const isLegacyAnonKey = key.startsWith('eyJ');

  if (!isPublishableKey && !isLegacyAnonKey) {
    window.LAMESA_SUPABASE_ERROR = 'La clave configurada no parece una Publishable key ni una clave anon antigua de Supabase.';
    console.error(window.LAMESA_SUPABASE_ERROR);
    return;
  }

  try {
    window.db = window.supabase.createClient(config.SUPABASE_URL.trim(), key);
    window.LAMESA_SUPABASE_ERROR = null;
  } catch (error) {
    window.LAMESA_SUPABASE_ERROR = 'No se pudo crear el cliente de Supabase: ' + error.message;
    console.error(window.LAMESA_SUPABASE_ERROR, error);
  }
})();
