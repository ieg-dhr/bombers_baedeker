<?xml version="1.0" encoding="UTF-8"?>
<!--<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:tei="http://www.tei-c.org/ns/1.0" xmlns:b="https://github.com/ieg-dhr/bombers_baedeker" version="2.0">-->
	<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns="http://www.tei-c.org/ns/1.0" version="2.0">
	<!--<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">-->
	<xsl:template match="@* | node()">
		<xsl:copy>
			<xsl:apply-templates select="@* | node()"/>
		</xsl:copy>
	</xsl:template>
	<!--Dateikopf-->
	<!-- -->
	<!-- -->
	<xsl:template match="processing-instruction('xml-model')"/>
	<xsl:template match="/">
		<xsl:processing-instruction name="xml-model">
			<xsl:text>href="http://www.tei-c.org/release/xml/tei/custom/schema/relaxng/tei_all.rng" type="application/xml" schematypens="http://relaxng.org/ns/structure/1.0</xsl:text>
		</xsl:processing-instruction>
		<xsl:processing-instruction name="xml-model">
			<xsl:text>href="http://www.tei-c.org/release/xml/tei/custom/schema/relaxng/tei_all.rng" type="application/xml"
schematypens="http://purl.oclc.org/dsdl/schematron</xsl:text>
		</xsl:processing-instruction>
		<xsl:apply-templates/>
	</xsl:template>
	<xsl:template match="books">
		<TEI>
			<teiHeader>
				<fileDesc>
					<titleStmt>
						<title>Title</title>
					</titleStmt>
					<publicationStmt>
						<p>Publication Information</p>
					</publicationStmt>
					<sourceDesc>
						<p>Information about the source</p>
					</sourceDesc>
				</fileDesc>
				<encodingDesc>
					<geoDecl xml:id="WGS84">World Geodetic System</geoDecl>
					<unitDecl>
						<unitDef xml:id="priority-rating">
							<desc>Definition Priority Rating ... von ... bis...</desc>
						</unitDef>
					</unitDecl>
				</encodingDesc>
			</teiHeader>
			<text>
				<group>
					<text>
						<front>
							<titlePage>
								<docTitle>
									<titlePart type="main"><xsl:apply-templates select="book[1]/title/text()"/></titlePart>
									<titlePart type="sub"><xsl:apply-templates select="book[1]/subtitle/text()"/></titlePart>
									<titlePart type="part"><xsl:apply-templates select="book[1]/part/text()"/></titlePart>
								</docTitle>
							</titlePage>
							<div type="preface">
								<p><xsl:apply-templates select="book[1]/preface/descendant::node()"/></p>
							</div>
						</front>
						<body>
							<list type="places">
								<xsl:for-each select="book[1]/city">
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</list>
						</body>
						<back>
							<xsl:for-each select="book[2]/postscript/pb">
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</back>
					</text>
					<text>
						<front>
							<titlePage>
								<docTitle>
									<titlePart type="main"><xsl:apply-templates select="book[2]/title/text()"/></titlePart>
									<titlePart type="sub"><xsl:apply-templates select="book[2]/subtitle/text()"/></titlePart>
									<titlePart type="part"><xsl:apply-templates select="book[2]/part/text()"/></titlePart>
								</docTitle>
							</titlePage>
							<div type="preface">
								<p><xsl:apply-templates select="book[1]/preface/descendant::node()"/></p>
							</div>
						</front>
						<body>
							<list type="places">
								<xsl:for-each select="book[2]/city">
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</list>
						</body>
						<back>
							<div type="index">
								<p>
									<xsl:apply-templates select="book[2]/index/descendant::node()"/>
								</p>
							</div>
							<xsl:for-each select="book[2]/postscript/pb">
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</back>
					</text>
				</group>
			</text>
		</TEI>
	</xsl:template>
</xsl:stylesheet>