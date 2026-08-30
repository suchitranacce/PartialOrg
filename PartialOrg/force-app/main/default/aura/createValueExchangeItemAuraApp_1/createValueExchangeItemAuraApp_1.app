<aura:application extends="ltng:outApp" implements="force:appHostable,flexipage:availableForAllPageTypes,flexipage:availableForRecordHome,force:hasRecordId,forceCommunity:availableForAllPageTypes,force:hasSObjectName" access="GLOBAL" >
    <aura:attribute name="accountId" type="String"/>
       <c:createValueExchangeItemFormLwc1 accountId="{!v.accountId}"/>
</aura:application>