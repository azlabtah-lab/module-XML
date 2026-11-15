<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/meteo">
    <html lang="fr">
      <head>
        <meta charset="UTF-8"/>
        <title>Relevés météorologiques</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 2rem; color: #233044; }
          h1 { color: #126782; }
          table { border-collapse: collapse; width: 100%; max-width: 760px; }
          th, td { border: 1px solid #cbd5e1; padding: 0.6rem; text-align: left; }
          th { background: #e6f4f7; }
          tbody tr:nth-child(even) { background: #f5f8fa; }
        </style>
      </head>
      <body>
        <h1>Relevés des températures</h1>
        <xsl:for-each select="mesure">
          <h2>Mesure du <xsl:value-of select="@date"/></h2>
          <table>
            <thead>
              <tr><th>Ville</th><th>Température (°C)</th></tr>
            </thead>
            <tbody>
              <xsl:for-each select="ville">
                <tr>
                  <td><xsl:value-of select="@nom"/></td>
                  <td><xsl:value-of select="@temperature"/> °C</td>
                </tr>
              </xsl:for-each>
            </tbody>
          </table>
        </xsl:for-each>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>