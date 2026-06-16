
function sendVkConfirmationString(res) {
    const code = String(VK_CONFIRMATION_TOKEN || '').trim().replace(/^\uFEFF|\s+/g, '');
    if (!code) return false;
    
    
    const buf = Buffer.from(code, 'utf8');
    res.writeHead(200, {
        'Content-Type': 'text/plain',
        'Cache-Control': 'no-store, no-transform',
        'X-Content-Type-Options': 'nosniff',
        'Content-Length': buf.length
    });
    res.end(buf);
    return true;
}