<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:fn="http://www.w3.org/2005/xpath-functions"
	xmlns:date="http://exslt.org/dates-and-times"
	xmlns:op="http://www.w3.org/TR/2002/WD-xquery-operators-20021115"
	xmlns:d="urn:iec62325.351:tc57wg16:451-3:publicationdocument:7:3"
	exclude-result-prefixes="xs xsl fn date op d">
	<xsl:output method="xml" indent="yes"></xsl:output>
	<xs:schema blockDefault="all"></xs:schema>
	
	<!-- Entsoe data normalizer.
	Changes the dates into xml standard format and adds start and end timestamps for each data point for easier usage.
	This makes the data larger, which may not be desired for all use cases, but makes it easier to use for some use cases.
	Changes the xml into simpler, nonstandard format, this can be adjusted as needed by changing the transformation to fit the purpose.
	-->
	
	<xsl:template match="/"
		>
		<document>
			<info>
				<timeInterval>
					<xsl:attribute name="start">
						<xsl:value-of select="concat(substring-before(./d:Publication_MarketDocument/d:period.timeInterval/d:start, 'Z'), ':00Z')"/>
					</xsl:attribute>
					<xsl:attribute name="end">
						<xsl:value-of select="concat(substring-before(./d:Publication_MarketDocument/d:period.timeInterval/d:end, 'Z'), ':00Z')"/>
					</xsl:attribute>
				</timeInterval>
			</info>
			<xsl:for-each
				select="./d:Publication_MarketDocument/d:TimeSeries/d:Period/d:Point">
				<point>
					<xsl:attribute name="periodStartTime"><xsl:value-of
						select="concat(substring-before(../d:timeInterval/d:start, 'Z'), ':00Z')" /></xsl:attribute>
					<xsl:attribute name="periodPosition">
						<xsl:value-of select="./d:position" />
					</xsl:attribute>
					<xsl:attribute name="resolution"><xsl:value-of
						select="../d:resolution" /></xsl:attribute>
					<xsl:attribute name="starttime">
						<xsl:call-template
								name="calculateTimeFromDurationAndMultiplier">
							<xsl:with-param name="datetime"
								select="concat(substring-before(../d:timeInterval/d:start, 'Z'), ':00Z')" />
							<xsl:with-param name="duration"
								select="../d:resolution" />
							<xsl:with-param name="multiplier"
								select="d:position - 1" />
						</xsl:call-template>
						</xsl:attribute>
					<xsl:attribute name="endtime">
						<xsl:choose>
							<xsl:when test="following-sibling::d:Point/d:position">
								<xsl:call-template
										name="calculateTimeFromDurationAndMultiplier">
									<xsl:with-param name="datetime"
										select="concat(substring-before(../d:timeInterval/d:start, 'Z'), ':00Z')" />
									<xsl:with-param name="duration"
										select="../d:resolution" />
									<xsl:with-param name="multiplier"
										select="following-sibling::d:Point/d:position -1" />
								</xsl:call-template>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="concat(substring-before(../d:timeInterval/d:end, 'Z'), ':00Z')"/>
							</xsl:otherwise>	
						</xsl:choose>
					</xsl:attribute>
					<xsl:attribute name="currency">
						<xsl:value-of select="../../d:currency_Unit.name" />
					</xsl:attribute>
					<xsl:attribute name="unit">
						<xsl:value-of select="../../d:price_Measure_Unit.name" />
					</xsl:attribute>
					<xsl:value-of select="./d:price.amount" />

				</point>
				<xsl:if test="./following-sibling::d:Point/d:position - 1 > ./d:position">
				<gap>
					<xsl:attribute name="missingcount">
						<xsl:value-of select="./following-sibling::d:Point/d:position - ./d:position"></xsl:value-of>
					</xsl:attribute>
					<xsl:attribute name="starttime">
						<xsl:call-template
								name="calculateTimeFromDurationAndMultiplier">
							<xsl:with-param name="datetime"
								select="concat(substring-before(../d:timeInterval/d:start, 'Z'), ':00Z')" />
							<xsl:with-param name="duration"
								select="../d:resolution" />
							<xsl:with-param name="multiplier"
								select="d:position - 1" />
						</xsl:call-template>
						</xsl:attribute>
					<xsl:attribute name="endtime">
						<xsl:choose>
							<xsl:when test="following-sibling::d:Point/d:position">
								<xsl:call-template
										name="calculateTimeFromDurationAndMultiplier">
									<xsl:with-param name="datetime"
										select="concat(substring-before(../d:timeInterval/d:start, 'Z'), ':00Z')" />
									<xsl:with-param name="duration"
										select="../d:resolution" />
									<xsl:with-param name="multiplier"
										select="following-sibling::d:Point/d:position -1" />
								</xsl:call-template>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="concat(substring-before(../d:timeInterval/d:end, 'Z'), ':00Z')"/>
							</xsl:otherwise>	
						</xsl:choose>
					</xsl:attribute>
				</gap>
				</xsl:if>
			</xsl:for-each>
		</document>
	</xsl:template>

	<xsl:template
		name="calculateTimeFromDurationAndMultiplier">
		<xsl:param name="datetime" />
		<xsl:param name="duration" />
		<xsl:param name="multiplier" />
		<xsl:choose>
			<xsl:when test="$multiplier &gt; 0">
				<xsl:call-template
					name="calculateTimeFromDurationAndMultiplier">
					<xsl:with-param name="datetime"
						select="date:add($datetime, $duration)" />
					<xsl:with-param name="duration" select="$duration" />
					<xsl:with-param name="multiplier"
						select="$multiplier - 1" />
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$datetime" />
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
