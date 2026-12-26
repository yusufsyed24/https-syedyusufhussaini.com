<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0"
  xmlns:html="http://www.w3.org/TR/REC-html40"
  xmlns:sitemap="http://www.sitemaps.org/schemas/sitemap/0.9"
  xmlns:image="http://www.google.com/schemas/sitemap-image/1.1"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html xmlns="http://www.w3.org/1999/xhtml">
      <head>
        <title>XML Sitemap — Syed Yusuf Hussaini</title>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
        <style>
          body { font-family: "Segoe UI", Arial, sans-serif; margin: 0; padding: 40px 20px;
                 background: linear-gradient(160deg, #1a0533 0%, #3b0a54 45%, #7b1e5e 75%, #0b3b4d 100%);
                 color: #fff; min-height: 100vh; }
          .wrap { max-width: 860px; margin: 0 auto; }
          h1 { font-size: 30px; margin: 0 0 6px; letter-spacing: .5px;
               background: linear-gradient(90deg, #ff5ec4, #ffb35c, #37e6ff);
               -webkit-background-clip: text; background-clip: text; color: transparent; }
          p.sub { color: #e8d9ff; margin: 0 0 26px; font-size: 15px; }
          table { width: 100%; border-collapse: collapse; background: rgba(255,255,255,.08);
                  border: 1px solid rgba(255,255,255,.25); border-radius: 14px; overflow: hidden;
                  backdrop-filter: blur(6px); }
          th { text-align: left; padding: 13px 16px; font-size: 13px; text-transform: uppercase;
               letter-spacing: 1px; color: #ffd7f2; background: rgba(0,0,0,.35); }
          td { padding: 14px 16px; border-top: 1px solid rgba(255,255,255,.14); font-size: 15px; }
          a { color: #7df3ff; text-decoration: none; word-break: break-all; }
          a:hover { text-decoration: underline; }
          .badge { display: inline-block; padding: 2px 10px; border-radius: 999px; font-size: 12px;
                   background: linear-gradient(90deg, #ff2e9a, #ff8a3d); color: #fff; font-weight: 600; }
          .foot { margin-top: 22px; color: #cdbcf5; font-size: 13px; }
        </style>
      </head>
      <body>
        <div class="wrap">
          <h1>XML Sitemap</h1>
          <p class="sub">Syed Yusuf Hussaini — Customer Success Executive at Leadrat, Dubai.
             This sitemap helps Google, Bing and AI search engines discover and index this website.</p>
          <table>
            <tr><th>Page</th><th>Last updated</th><th>Priority</th><th>Images</th></tr>
            <xsl:for-each select="sitemap:urlset/sitemap:url">
              <tr>
                <td><a href="{sitemap:loc}"><xsl:value-of select="sitemap:loc"/></a></td>
                <td><xsl:value-of select="sitemap:lastmod"/></td>
                <td><span class="badge"><xsl:value-of select="sitemap:priority"/></span></td>
                <td><xsl:value-of select="count(image:image)"/></td>
              </tr>
            </xsl:for-each>
          </table>
          <p class="foot">Generated for https://syedyusufhussaini.com/ · Submitted via robots.txt and Google Search Console.</p>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
