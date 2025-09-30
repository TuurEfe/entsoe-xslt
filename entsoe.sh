#!/bin/bash
#"&contract_MarketAgreement.Type=A01 = day ahead

curl "https://web-api.tp.entsoe.eu/api?documentType=A44&contract_MarketAgreement.Type=A01&periodStart="`date +%Y%m%d%H%M --date="today 00:00"`"&periodEnd="`date +%Y%m%d%H%M --date="tomorrow + 1 day 00:00"`"&out_Domain=10YFI-1--------U&in_Domain=10YFI-1--------U&securityToken=`cat token.txt`"


