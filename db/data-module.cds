namespace mycapm.db;

using { cuid, Currency } from '@sap/cds/common';
using {mycapm.commons} from './commons';


context master
{
    entity businesspartner
    {
        key NODE_KEY : commons.Guid @title : '{i18n>XLBL_BPKEY}';
        BP_ROLE : String(4);
        EMAIL_ADDRESS : String(100);
        PHONE_NUMBER : String(40);
        FAX_NUMBER : String(16);
        WEB_ADDRESS : String(44);
        BP_ID : String(40) @title : '{i18n>XLBL_BPID}';
        COMPANY_NAME : String(200) @title : '{i18n>XLBL_COMPANY}';
        ADDRESS_GUID : Association to one address @title : '{i18n>XLBL_ADDRKEY}';
    }

    entity address
    {
        key NODE_KEY : commons.Guid @title : '{i18n>XLBL_ADDRKEY}';
        CITY : String(44);
        COUNTRY : String(44) @title : '{i18n>XLBL_COUNTRY}';
        POSTAL_CODE : String(10);
        STREET : String(40);
        BUILDING : String(105);
        ADDRESS_TYPE : String(100);
        VAL_START_DATE : Date;
        VAL_END_DATE : Date;
        LATITUDE : Decimal;
        LONGITUDE : Decimal;
        businesspartner : Association to one businesspartner on businesspartner.ADDRESS_GUID = $self;
    }

    entity product {
        key NODE_KEY : commons.Guid @title : '{i18n>XLBL_PRODKEY}';
        PRODUCT_ID : String(40) @title : '{i18n>XLBL_PRODID}';
        TYPE_CODE : String(40);
        CATEGORY : String(40) @title : '{i18n>XLBL_PRODCAT}';
        DESCRIPTION : localized String(255) @title : '{i18n>XLBL_PRODDESC}';
        SUPLIER_GUID : Association to businesspartner @title : '{i18n>XLBL_BPKEY}';
        TAX_TARIF_CODE : Integer;
        MEASURE_UNIT : String(2); 
        WEIGHT_MEASURE : Decimal(5,2);
        WEIGHT_UNIT : String(28);
        CURRENCY_CODE : String(4);
        PRICE : Decimal(15,2);
        WIDTH : Decimal(15,2);
        DEPTH : Decimal(15,2);
        HEIGHT : Decimal(15,2);
        DIM_UNIT : String(2);
 
    }

    entity employees : cuid
    {
        nameFirst : String(40);
        nameLast : String(40);
        nameInitials : String(40);
        sex : String(1);
        language : String(1);
        phoneNumber : String(20);
        email : String(30);
        currency : Currency;
        salaryAccount : Decimal(10,2);
        accountNumber : String(16);
        bankId : String(8);
        bankName : String(64);
    }
}

context transaction {

    entity purchaseorder : commons.Amount {
        key NODE_KEY : commons.Guid;
        PO_ID: String(40) @title : '{i18n>XLBL_POID}';
        PARTNER_GUID: Association to one master.businesspartner @title : '{i18n>XLBL_BPKEY}';
        LIFECYCLE_STATUS: String(1) @title : '{i18n>LIFESTATUS}';
        OVERALL_STATUS: String(1) @title : '{i18n>OVERALLSTATUS}';
        Items: Composition of many poitems on Items.PARENT_KEY = $self;
    }

    entity poitems : commons.Amount {
        key NODE_KEY: commons.Guid;
        PARENT_KEY: Association to one purchaseorder @title : '{i18n>XCOL_POKEY}';
        PO_ITEM_POS: Integer @title : '{i18n>ITEMPOS}';
        PRODUCT_GUID: Association to one master.product @title : '{i18n>XLBL_PRODKEY}';
    }
}