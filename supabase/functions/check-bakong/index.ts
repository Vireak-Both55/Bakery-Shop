import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
const BAKONG_MD5_URL = "https://api-bakong.nbc.gov.kh/v1/check_transaction_by_md5";
const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const token = Deno.env.get("BAKONG_TOKEN");

    if (!token) {
      console.error("❌ SETUP ERROR: BAKONG_TOKEN is missing in Supabase Dashboard Secrets!");
      return new Response(
        JSON.stringify({ paid: false, error: "Server credential configuration missing." }),
        { status: 200, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }

    const url = new URL(req.url);
    const md5 = url.searchParams.get("md5");

    if (!md5) {
      return new Response(
        JSON.stringify({ paid: false, error: "Missing md5 parameter" }),
        { status: 400, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }

    console.log(`Checking payment for MD5: ${md5}`);

    const response = await fetch(BAKONG_MD5_URL, {
      method: "POST",
      headers: {
        "Authorization": `Bearer ${token}`,
        "Content-Type": "application/json",
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36",
      },
      body: JSON.stringify({ md5 }),
    });
    if (response.status === 404) {
      return new Response(
        JSON.stringify({ paid: false, status: "PENDING", message: "Transaction not found yet." }),
        { status: 200, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }
    if (!response.ok) {
      const errorText = await response.text();
      console.error(`❌ Upstream Error. Status: ${response.status}. Body: ${errorText}`);
            return new Response(
        JSON.stringify({ paid: false, error: "Bakong API rejected authorization credentials", details: errorText }),
        { status: 200, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }

    const result = await response.json();
    console.log("Bakong Response Data:", result);
    
    const isPaid = result?.data?.status?.toUpperCase() === "SUCCESS";

    return new Response(
      JSON.stringify({
        paid: isPaid,
        status: result?.data?.status ?? "UNKNOWN",
        data: result?.data ?? null,
      }),
      { status: 200, headers: { ...corsHeaders, "Content-Type": "application/json" } }
    );

  } catch (e) {
    console.error("Server Crash Error:", e);
    return new Response(
      JSON.stringify({ paid: false, error: String(e) }),
      { status: 500, headers: { ...corsHeaders, "Content-Type": "application/json" } }
    );
  }
});