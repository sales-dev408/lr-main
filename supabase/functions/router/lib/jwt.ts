import jwt, { type SignOptions } from 'npm:jsonwebtoken@9.0.3';
import { config } from './config.ts';
import type { JwtClaims, Role } from './types.ts';

export function signJwt(payload: { sub: string; role: Role; email?: string | null }, expiresIn = config.jwtExpiresIn): string {
  return jwt.sign({ ...payload, sub: payload.sub }, config.jwtSecret, { expiresIn: expiresIn as SignOptions['expiresIn'] });
}

export function verifyJwt(token: string): JwtClaims {
  return jwt.verify(token, config.jwtSecret) as JwtClaims;
}
