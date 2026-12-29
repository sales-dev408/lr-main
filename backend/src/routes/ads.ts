import type { FastifyInstance } from 'fastify';
import { z } from 'zod';
import { dbQuery } from '../db/pool.js';

const adShape = {
  slot: z.number().int().min(1).max(5).optional(),
  image_url: z.string().min(1).optional(),
  link_url: z.string().optional().nullable(),
  active: z.boolean().optional(),
};

const adSchema = z.object(adShape).extend({
  slot: z.number().int().min(1).max(5),
  image_url: z.string().min(1),
  active: z.boolean().default(true),
});

// PATCH must not inherit create-time defaults; otherwise every partial update
// would silently reactivate the ad.
const adUpdateSchema = z.object(adShape);

export async function registerAdsRoutes(fastify: FastifyInstance): Promise<void> {
  fastify.get('/api/ads', { config: { rateLimit: { max: 60, timeWindow: '1 minute' } } }, async () => {
    return dbQuery(
      'SELECT id, slot, image_url, link_url, active, created_at, updated_at FROM ads WHERE active = true ORDER BY slot',
    );
  });

  fastify.get('/api/admin/ads', { preHandler: fastify.requireRole(['admin']), config: { rateLimit: { max: 60, timeWindow: '1 minute' } } }, async () => {
    return dbQuery(
      'SELECT id, slot, image_url, link_url, active, created_at, updated_at FROM ads ORDER BY slot',
    );
  });

  fastify.post(
    '/api/admin/ads',
    { preHandler: fastify.requireRole(['admin']), config: { rateLimit: { max: 60, timeWindow: '1 minute' } } },
    async (request, reply) => {
      const body = adSchema.parse(request.body);
      const rows = await dbQuery(
        `INSERT INTO ads (slot, image_url, link_url, active)
         VALUES ($1, $2, $3, $4)
         ON CONFLICT (slot) DO UPDATE
         SET image_url = EXCLUDED.image_url,
             link_url = EXCLUDED.link_url,
             active = EXCLUDED.active,
             updated_at = now()
         RETURNING *`,
        [body.slot, body.image_url, body.link_url ?? null, body.active],
      );
      // Return the stored row rather than echoing the request body.
      return reply.code(201).send(rows[0]);
    },
  );

  fastify.patch(
    '/api/admin/ads/:id',
    { preHandler: fastify.requireRole(['admin']), config: { rateLimit: { max: 60, timeWindow: '1 minute' } } },
    async (request, reply) => {
      const id = (request.params as { id: string }).id;
      const body = adUpdateSchema.parse(request.body);
      // Only keys actually present are written, so an explicit `null` clears a
      // column (e.g. link_url) while an omitted key leaves it untouched.
      const columnMap: Record<string, string> = {
        slot: 'slot',
        image_url: 'image_url',
        link_url: 'link_url',
        active: 'active',
      };
      const entries = Object.entries(body).filter(([key, value]) => value !== undefined && columnMap[key]);
      let rows: Record<string, unknown>[];
      try {
        if (entries.length === 0) {
          rows = await dbQuery(
            'SELECT id, slot, image_url, link_url, active, created_at, updated_at FROM ads WHERE id = $1',
            [id],
          );
        } else {
          const setClauses = entries.map(([key], index) => `${columnMap[key]} = $${index + 2}`);
          rows = await dbQuery(
            `UPDATE ads SET ${setClauses.join(', ')}, updated_at = now()
             WHERE id = $1
             RETURNING id, slot, image_url, link_url, active, created_at, updated_at`,
            [id, ...entries.map(([, value]) => value)],
          );
        }
      } catch (error) {
        if ((error as { code?: string }).code === '23505') {
          return reply.code(409).send({ error: 'Another ad already occupies that slot' });
        }
        throw error;
      }
      if (rows.length === 0) {
        return reply.code(404).send({ error: 'Ad not found' });
      }
      return rows[0];
    },
  );

  fastify.delete(
    '/api/admin/ads/:id',
    { preHandler: fastify.requireRole(['admin']), config: { rateLimit: { max: 60, timeWindow: '1 minute' } } },
    async (request, reply) => {
      const id = (request.params as { id: string }).id;
      const rows = await dbQuery<{ id: string }>('DELETE FROM ads WHERE id = $1 RETURNING id', [id]);
      if (rows.length === 0) {
        return reply.code(404).send({ error: 'Ad not found' });
      }
      return { deleted: true };
    },
  );
}
