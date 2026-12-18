// GLAM Slim Journey — Supabase configuration
// 1) supabase.com တွင် Project အသစ် ဖန်တီးပါ
// 2) Project Settings → API မှ Project URL နှင့် anon public key ကို ကူးယူပြီး အောက်တွင် အစားထိုးပါ
// 3) SQL Editor တွင် supabase-setup.sql ကို run ပါ
// ဤ file တွင် key မထည့်ရသေးပါက Website သည် Demo Mode (Local Data) ဖြင့် အလုပ်လုပ်ပါမည်။
window.GLAM_CONFIG = {
  SUPABASE_URL: "https://YOUR-PROJECT.supabase.co",
  SUPABASE_ANON_KEY: "YOUR-ANON-PUBLIC-KEY"
};
