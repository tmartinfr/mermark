// Chrome shows raw text files as a lone <pre>; leave real HTML pages (e.g. GitHub blob views) alone.
const pre = document.querySelector('body > pre');
if (pre && /^text\/(plain|markdown|x-markdown)$/.test(document.contentType)) render(pre.textContent);

async function render(source) {
  document.body.className = 'md-view';
  // Sanitize: the markdown may contain raw HTML, which would otherwise run on the file's origin.
  document.body.innerHTML = DOMPurify.sanitize(marked.parse(source));
  document.title = document.querySelector('h1')?.textContent || decodeURIComponent(location.pathname.split('/').pop());

  const nodes = [...document.querySelectorAll('pre > code.language-mermaid')].map((code) => {
    const div = document.createElement('div');
    div.className = 'mermaid';
    div.textContent = code.textContent;
    code.parentElement.replaceWith(div);
    return div;
  });
  if (!nodes.length) return;
  const dark = matchMedia('(prefers-color-scheme: dark)').matches;
  mermaid.initialize({ startOnLoad: false, theme: dark ? 'dark' : 'default' });
  await mermaid.run({ nodes, suppressErrors: true });
}
