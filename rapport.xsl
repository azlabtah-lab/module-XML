<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/rapport">
    <html lang="fr">
      <head>
        <meta charset="UTF-8"/>
        <title>Liste des mandats</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 2rem; color: #1f2937; }
          h1 { color: #075985; }
          table { border-collapse: collapse; width: 100%; }
          th, td { border: 1px solid #94a3b8; padding: 0.55rem; text-align: left; }
          th { background: #dbeafe; }
          tbody tr:nth-child(even) { background: #f8fafc; }
          .recu { color: #166534; font-weight: bold; }
          .non-recu { color: #991b1b; font-weight: bold; }
        </style>
      </head>
      <body>
        <h1>Liste des mandats</h1>
        <table>
          <thead>
            <tr>
              <th>Numéro</th>
              <th>Date</th>
              <th>Montant</th>
              <th>État</th>
              <th>Expéditeur</th>
              <th>Destinataire</th>
            </tr>
          </thead>
          <tbody>
            <xsl:for-each select="mandat">
              <tr>
                <td><xsl:value-of select="@num"/></td>
                <td><xsl:value-of select="@date"/></td>
                <td><xsl:value-of select="@montant"/></td>
                <td>
                  <xsl:choose>
                    <xsl:when test="@etat='reçu'">
                      <span class="recu"><xsl:value-of select="@etat"/></span>
                    </xsl:when>
                    <xsl:otherwise>
                      <span class="non-recu"><xsl:value-of select="@etat"/></span>
                    </xsl:otherwise>
                  </xsl:choose>
                </td>
                <td>
                  <xsl:value-of select="expediteur/@prenom"/>
                  <xsl:text> </xsl:text>
                  <xsl:value-of select="expediteur/@nom"/>
                  <br/>
                  CIN : <xsl:value-of select="expediteur/@cin"/>
                  <br/>
                  Ville : <xsl:value-of select="expediteur/@ville"/>
                </td>
                <td>
                  <xsl:value-of select="destinataire/@prenom"/>
                  <xsl:text> </xsl:text>
                  <xsl:value-of select="destinataire/@nom"/>
                  <br/>
                  CIN : <xsl:value-of select="destinataire/@cin"/>
                  <br/>
                  Ville : <xsl:value-of select="destinataire/@ville"/>
                </td>
              </tr>
            </xsl:for-each>
          </tbody>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
