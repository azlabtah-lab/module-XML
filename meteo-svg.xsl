<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns="http://www.w3.org/2000/svg">
  <xsl:output method="xml" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/meteo">
    <svg width="800" height="430" viewBox="0 0 800 430" role="img"
         aria-labelledby="titre description">
      <title id="titre">Histogramme animé des températures</title>
      <desc id="description">
        Températures par ville pour la mesure du <xsl:value-of select="mesure[1]/@date"/>.
      </desc>
      <rect width="800" height="430" fill="#f7fbfc" rx="12"/>
      <text x="400" y="35" text-anchor="middle" font-family="Arial, sans-serif"
            font-size="22" font-weight="bold" fill="#17465a">
        Températures du <xsl:value-of select="mesure[1]/@date"/>
      </text>
      <line x1="35" y1="320" x2="765" y2="320" stroke="#526879" stroke-width="2"/>
      <xsl:for-each select="mesure[1]/ville">
        <xsl:variable name="x" select="35 + (position() - 1) * 90"/>
        <xsl:variable name="hauteur" select="number(@temperature) * 5"/>
        <rect x="{$x}" y="320" width="54" height="0" rx="5" fill="#168aad">
          <animate attributeName="height" from="0" to="{$hauteur}"
                   dur="1s" begin="0.15s" fill="freeze"/>
          <animate attributeName="y" from="320" to="{320 - $hauteur}"
                   dur="1s" begin="0.15s" fill="freeze"/>
        </rect>
        <text x="{$x + 27}" y="{310 - $hauteur}" text-anchor="middle"
              font-family="Arial, sans-serif" font-size="14" fill="#17465a">
          <xsl:value-of select="@temperature"/>°
        </text>
        <text x="{$x + 27}" y="345" text-anchor="middle"
              font-family="Arial, sans-serif" font-size="12" fill="#233044">
          <xsl:value-of select="@nom"/>
        </text>
      </xsl:for-each>
      <text x="400" y="390" text-anchor="middle" font-family="Arial, sans-serif"
            font-size="14" fill="#526879">Ville</text>
      <text x="20" y="180" text-anchor="middle" font-family="Arial, sans-serif"
            font-size="14" fill="#526879" transform="rotate(-90 20 180)">
        Température (°C)
      </text>
    </svg>
  </xsl:template>
</xsl:stylesheet>