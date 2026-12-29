import { NBA_NEWS_FEED_URL } from './allStar';

// ESPN NBA RSS feed for the All-Star tab's news section. React Native has no
// DOM parser, so items are extracted with lightweight tag/regex parsing.
export interface NbaNewsItem {
  title: string;
  link: string;
  description: string;
  pubDate: string | null;
}

const HTML_ENTITIES: Record<string, string> = {
  '&amp;': '&',
  '&lt;': '<',
  '&gt;': '>',
  '&quot;': '"',
  '&apos;': "'",
  '&#39;': "'",
  '&#039;': "'",
  '&#x27;': "'",
  '&nbsp;': ' ',
};

function decodeEntities(value: string): string {
  return value
    .replace(/<!\[CDATA\[([\s\S]*?)\]\]>/g, '$1')
    .replace(/<[^>]+>/g, ' ')
    // Single-pass replacement intentionally decodes one entity layer only.
    .replace(/&(?:amp|lt|gt|quot|apos|nbsp|#0?39|#x27);/gi, (entity) => HTML_ENTITIES[entity.toLowerCase()] ?? entity)
    .replace(/\s+/g, ' ')
    .trim();
}

function tagValue(item: string, tag: string): string {
  const match = new RegExp(`<${tag}[^>]*>([\\s\\S]*?)<\\/${tag}>`, 'i').exec(item);
  return match ? decodeEntities(match[1]) : '';
}

export function parseRssItems(xml: string): NbaNewsItem[] {
  const items: NbaNewsItem[] = [];
  const itemRe = /<item[\s>]([\s\S]*?)<\/item>/gi;
  let match: RegExpExecArray | null;
  while ((match = itemRe.exec(xml)) !== null && items.length < 40) {
    const block = match[1];
    const title = tagValue(block, 'title');
    const link = tagValue(block, 'link');
    if (!title || !link) continue;
    items.push({
      title,
      link,
      description: tagValue(block, 'description'),
      pubDate: tagValue(block, 'pubDate') || null,
    });
  }
  return items;
}

export async function fetchNbaNews(): Promise<NbaNewsItem[]> {
  const res = await fetch(NBA_NEWS_FEED_URL, { headers: { Accept: 'application/rss+xml, text/xml, */*' } });
  if (!res.ok) {
    throw new Error(`News feed returned ${res.status}`);
  }
  const xml = await res.text();
  const items = parseRssItems(xml);
  if (items.length === 0) {
    throw new Error('No news items found');
  }
  return items;
}
