const fs = require('fs');
const { parse } = require('node-html-parser');

const html = fs.readFileSync('listings.html', 'utf8');
const root = parse(html);

const allRows = [];
const HEADERS = ['Name', 'Address', 'City', 'Phone', 'Zip'];

for (const heading of root.querySelectorAll('h2.wsite-content-title')) {
  const sectionName = heading.text.replace(/\u00a0/g, ' ').trim();
  let table = null;
  let sibling = heading.nextElementSibling;
  while (sibling && !table) {
    if (sibling.tagName?.toLowerCase() === 'div') {
      table = sibling.querySelector('.wsite-multicol-table');
    }
    sibling = sibling.nextElementSibling;
  }
  if (!table) continue;

  const cols = table.querySelectorAll('td.wsite-multicol-col').map((td) =>
    td.querySelectorAll('div.paragraph').map((div) => {
      const link = div.querySelector('a[href]')?.getAttribute('href') || '';
      const text = div.text.replace(/\u00a0/g, ' ').replace(/\s+/g, ' ').trim();
      return text ? { text, link } : null;
    }).filter(Boolean),
  );

  const maxRows = cols.length ? Math.max(...cols.map((c) => c.length)) : 0;
  for (let r = 0; r < maxRows; r++) {
    const row = { section: sectionName };
    cols.forEach((c, idx) => {
      const header = HEADERS[idx] || `Col${idx}`;
      const item = c[r] || { text: '', link: '' };
      row[header] = item.text;
      if (item.link && header === 'Name') row.Link = item.link.replace(/^\//, '');
    });
    allRows.push(row);
  }
}

fs.writeFileSync('vendors_raw.json', JSON.stringify(allRows, null, 2));
console.log('rows', allRows.length);
