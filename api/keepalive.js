// GET /api/keepalive : called once a day by a Vercel Cron Job (see vercel.json).
// A free Supabase project is paused after 7 days without activity; this tiny query keeps it awake.
'use strict';
const { env, supa, send } = require('../lib/server.js');

module.exports = async (req, res) => {
  // When CRON_SECRET is set in Vercel, its cron sends "Authorization: Bearer <secret>"; anyone else gets 401.
  const secret = env('CRON_SECRET', '');
  if (secret && req.headers.authorization !== `Bearer ${secret}`) return send(res, 401, { ok: false });
  try {
    await supa().select('offres', 'select=id&limit=1');
    return send(res, 200, { ok: true });
  } catch (e) {
    console.error('[keepalive]', e.message);
    return send(res, 500, { ok: false });
  }
};
