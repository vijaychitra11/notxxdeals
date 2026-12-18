NOTXX DEALS - front-end site (single file)

OPEN IT
  Double-click index.html. It runs in any modern browser, no install needed.
  Logos are embedded inside the file. Google Fonts load from the internet.

PUT IT ONLINE (free options)
  Netlify: drag the notxx-deals folder onto app.netlify.com/drop
  Vercel / GitHub Pages / Cloudflare Pages also work for a single index.html.

EDIT THINGS (open index.html in a text editor, search for these)
  const P=[            products: name n, validity v, description d, price p (null = no price), oos:1 = out of stock
  const DET={          details popup text per product: inc (what you get), how (how to redeem), elig (who can use it), terms
  const UPI='',PAYEE='NOTXX DEALS',SB_URL='',SB_KEY=''   UPI ID shows a QR with the total filled in; SB_URL and SB_KEY (Supabase) save orders
  Notxxdealss_bot      your Telegram support link (search and replace to change it)
  --p / --s / --mixg   colors at the top of the CSS

WHAT IT DOES NOT HAVE YET
  No server. Orders are saved only in the customer's own browser, and the
  Order ID (ND-YYYY-XXXXXX) is created in the browser. Real unique IDs, login,
  admin dashboard and payment verification need the backend (Next.js + database).

SUPABASE PAYMENT CHECK (manual, no payment gateway needed)
  1. Create a free project at supabase.com, run supabase.sql in the SQL Editor (creates a manual_payments table like OPAI's).
  2. In index.html set SB_URL (Project URL) and SB_KEY (the public "anon" key).
  3. Host the folder yourself (Netlify/Vercel). The Claude preview link blocks Supabase.
  Flow: customer pays QR -> enters 12-digit UTR -> order saved as 'checking' ->
  you check your bank/UPI app -> set status to 'paid' or 'rejected' in
  Supabase Table Editor -> the customer's screen updates by itself.
  Use only the public key (anon eyJ... or sb_publishable_...). Never the service_role or sb_secret_ key.
