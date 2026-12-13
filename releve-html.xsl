<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/releve">
    <xsl:variable name="totalDebit"
                  select="sum(operations/operation[@type='DEBIT']/@montant)"/>
    <xsl:variable name="totalCredit"
                  select="sum(operations/operation[@type='CREDIT']/@montant)"/>
    <html lang="fr">
      <head>
        <meta charset="UTF-8"/>
        <title>Relevé bancaire</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 2rem; color: #1f2937; }
          h1 { color: #075985; }
          .carte { display: flex; gap: 1rem; flex-wrap: wrap; margin-bottom: 1.5rem; }
          .total { border-radius: 8px; padding: 1rem 1.25rem; min-width: 180px; }
          .credit { background: #dcfce7; color: #166534; }
          .debit { background: #fee2e2; color: #991b1b; }
          table { border-collapse: collapse; width: 100%; max-width: 900px; }
          th, td { border: 1px solid #cbd5e1; padding: 0.65rem; text-align: left; }
          th { background: #e0f2fe; }
          tbody tr:nth-child(even) { background: #f8fafc; }
        </style>
      </head>
      <body>
        <h1>Relevé bancaire</h1>
        <p><strong>RIB :</strong> <xsl:value-of select="@RIB"/></p>
        <p><strong>Date du relevé :</strong> <xsl:value-of select="dateReleve"/></p>
        <p><strong>Solde :</strong> <xsl:value-of select="solde"/></p>
        <p>
          <strong>Période :</strong>
          du <xsl:value-of select="operations/@dateDebut"/>
          au <xsl:value-of select="operations/@dateFin"/>
        </p>
        <div class="carte">
          <div class="total credit">
            <strong>Total crédit</strong><br/>
            <xsl:value-of select="$totalCredit"/>
          </div>
          <div class="total debit">
            <strong>Total débit</strong><br/>
            <xsl:value-of select="$totalDebit"/>
          </div>
        </div>
        <table>
          <thead>
            <tr>
              <th>Type</th>
              <th>Date</th>
              <th>Montant</th>
              <th>Description</th>
            </tr>
          </thead>
          <tbody>
            <xsl:for-each select="operations/operation">
              <tr>
                <td><xsl:value-of select="@type"/></td>
                <td><xsl:value-of select="@date"/></td>
                <td><xsl:value-of select="@montant"/></td>
                <td><xsl:value-of select="@description"/></td>
              </tr>
            </xsl:for-each>
          </tbody>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
