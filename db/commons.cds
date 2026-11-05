namespace mycapm.commons;
using { Currency } from '@sap/cds/common';


type Gender : String(1) enum{
    male = 'M';
    female = 'F';
    undisclosed = 'U';
};

type AmountT : Decimal(10,2) @(
    semantics.amount.currencyCode : 'CURRENCY_code',
    sap.unit : 'CURRENCY_code'
);

aspect Amount {
    CURRENCY : Currency @title : '{i18n>XLBL_CURR}';
    GROSS_AMOUNT : AmountT @title : '{i18n>XLBL_GROSS}';
    NET_AMOUNT : AmountT @title : '{i18n>XLBL_NET}';
    TAX_AMOUNT : AmountT @title : '{i18n>XLBL_TAX}';
}

type Guid : String(50);

type PhoneNumber : String(30)@assert.format : '/^(?:\(\d{3}\)|\d{3})[-.\s]?\d{3}[-.\s]?\d{4}$/';
type Email : String(30)@assert.format : '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/';



