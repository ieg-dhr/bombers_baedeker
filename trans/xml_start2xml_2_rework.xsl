<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns="http://www.tei-c.org/ns/1.0" version="2.0">
<!--	<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">-->
	<xsl:template match="@* | node()">
		<xsl:copy>
			<xsl:apply-templates select="@* | node()"/>
		</xsl:copy>
	</xsl:template>
	<!--Umbrüche-->
	<!-- -->
	<!-- -->
	<xsl:template match="pb">
		<pb>
		<xsl:copy-of select="@n"/>
		<xsl:attribute name="facs">
			<xsl:value-of select="@url"/>
		</xsl:attribute>
		</pb>
	</xsl:template>
	<xsl:template match="lb">
<lb/>
	</xsl:template>
	<!--places-->
	<!-- -->
	<!-- -->
	<xsl:template match="city">
		<item>
			<xsl:attribute name="n">
				<xsl:value-of select="@name"/>
			</xsl:attribute>
			<placeName>
				<settlement><xsl:value-of select="@name"/></settlement>
				<region><xsl:value-of select="state"/></region>
				<geo decls="#WGS84"><xsl:value-of select="coordinates"/></geo>
				<dimensions type="distance-from-london">
					<dim unit="miles"><xsl:value-of select="distance"/></dim>
				</dimensions>
				<population>
					<desc><xsl:value-of select="population"/></desc>
				</population>
			</placeName>
			<xsl:if test="Description">
			<p>
				<xsl:value-of select="Description"/>
			</p>
			</xsl:if>
			<xsl:if test="population/following-sibling::*[not(self::Description)]">
			<list type="industries_infrastructure">
				<xsl:apply-templates select="population/following-sibling::*[not(self::Description)]"/>
			</list>
			</xsl:if>
		</item>
	</xsl:template>
	<!--industries_infrastructure-->
	<!-- -->
	<!-- -->
	<xsl:template match="Engineering_and_Armaments">
		<item>
			<label n="Engineering_and_Armaments">Engineering and Armaments</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Chemicals_and_Explosives">
		<item>
			<label n="Chemicals_and_Explosives">Chemicals and Explosives</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Transportation">
		<item>
			<label n="Transportation">Transportation</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Public_Utility_Services">
		<item>
			<label n="Public_Utility_Services">Public Utility Services</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Solid_Fuels">
		<item>
			<label n="Solid_Fuels">Solid Fuels</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Non-Ferrous_Metal_Manufacture_and_Fabrication">
		<item>
			<label n="Non-Ferrous_Metal_Manufacture_and_Fabrication">Non-Ferrous Metal Manufacture and Fabrication</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Liquid_Fuels_and_Substitutes">
		<item>
			<label n="Liquid_Fuels_and_Substitutes">Liquid Fuels and Substitutes</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Aircraft_and_Aero-Engines">
		<item>
			<label n="Aircraft_and_Aero-Engines">Aircraft and Aero-Engines</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Textiles__Rayon__Pulp_and_Paper">
		<item>
			<label n="Textiles_Rayon_Pulp_and_Paper">Textiles, Rayon, Pulp and Paper</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Foodstuffs">
		<item>
			<label n="Foodstuffs">Foodstuffs</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Leather">
		<item>
			<label n="Leather">Leather</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Iron__Steel_and_Ferro-Alloys">
		<item>
			<label n="Iron_Steel_and_Ferro-Alloys">Iron Steel and Ferro-Alloys</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Shipbuilding">
		<item>
			<label n="Shipbuilding">Shipbuilding</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Rubber_and_Tyres">
		<item>
			<label n="Rubber_and_Tyres">Rubber and Tyres</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
	<xsl:template match="Miscellaneous_Industries">
		<item>
			<label n="Miscellaneous_Industries">Miscellaneous Industries</label>
			<list type="companies_public-facilities">
				<item><xsl:apply-templates/></item>
			</list>
		</item>
	</xsl:template>
</xsl:stylesheet>
