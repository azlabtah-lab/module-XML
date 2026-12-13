<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/releve">
    <xsl:variable name="operationsCredit"
                  select="operations/operation[@type='CREDIT']"/>
    <html lang="fr">
      <head>
        <meta charset="UTF-8"/>
        <title>Opérations CREDIT</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 2rem; color: #1f2937; }
          h1 { color: #166534; }
          table { border-collapse: collapse; width: 100%; max-width: 800px; }
          th, td { border: 1px solid #cbd5e1; padding: 0.65rem; text-align: left; }
          th { background: #dcfce7; }
          tbody tr:nth-child(even) { background: #f0fdf4; }
        </style>
      </head>
      <body>
        <h1>Opérations de type CREDIT</h1>
        <p><strong>RIB :</strong> <xsl:value-of select="@RIB"/></p>
        <table>
          <thead>
            <tr>
              <th>Date</th>
              <th>Montant</th>
              <th>Description</th>
            </tr>
          </thead>
          <tbody>
            <xsl:for-each select="$operationsCredit">
              <tr>
                <td><xsl:value-of select="@date"/></td>
                <td><xsl:value-of select="@montant"/></td>
                <td><xsl:value-of select="@description"/></td>
              </tr>
            </xsl:for-each>
          </tbody>
        </table>
        <p>
          <strong>Total des opérations CREDIT :</strong>
          <xsl:value-of select="sum($operationsCredit/@montant)"/>
        </p>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
