using CatalogService as service from '../../srv/CatalogService';

annotate service.POs with @(

    UI.SelectionFields:[
        PO_ID,
        PARTNER_GUID.COMPANY_NAME,
        PARTNER_GUID.ADDRESS_GUID.COUNTRY,
        GROSS_AMOUNT,
        CURRENCY_code,
        OVERALL_STATUS
    ],

    UI.LineItem:[
    {
        $Type : 'UI.DataField',
        Value : PO_ID,
    },
    {
        $Type : 'UI.DataField',
        Value :  PARTNER_GUID.COMPANY_NAME,
    },
     {
        $Type : 'UI.DataField',
        Value :  PARTNER_GUID.ADDRESS_GUID.COUNTRY,
    },
    {
        $Type : 'UI.DataField',
        Value : GROSS_AMOUNT,
    },
    {
        $Type: 'UI.DataFieldForAction',
         Label: 'Boost',
         Action: 'CatalogService.boost',
         Inline: true
    },
    {
        $Type : 'UI.DataField',
        Value : CURRENCY_code,
    },
    {
        $Type: 'UI.DataField',
        Value: OverAllStatusText,
        Criticality: IconColor
    },
],
UI.HeaderInfo:{
    TypeName: 'Purchase order',
    TypeNamePlural: 'Purchase orders',
    Title: { Value : PO_ID },
    Description: { Value : PARTNER_GUID.COMPANY_NAME },
    ImageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_IFYiIJnBWPVP7y5rTeHdLRAxxuvezLr8NR_Fe7cEWA&s=10'
},

UI.Facets:[
    {
        $Type: 'UI.CollectionFacet',
        Label: 'General Information',
        Facets: [
            {
                $Type: 'UI.ReferenceFacet',
                Label: 'Order Details',
                Target: '@UI.Identification',
            },
            {
                $Type: 'UI.ReferenceFacet',
                Label: 'Configuration Details',
                Target: '@UI.FieldGroup#Messi',
            },
            {
                $Type: 'UI.ReferenceFacet',
                Label: 'Status Info',
                Target: '@UI.FieldGroup#Neymar',
            },
        ]
    },
],
UI.Identification: [
    {
        $Type : 'UI.DataField',
        Value : PO_ID,
    },
    {
        $Type : 'UI.DataField',
        Value : PARTNER_GUID_NODE_KEY,
    },
    {
        $Type : 'UI.DataField',
        Value : LIFECYCLE_STATUS,
    },
],
UI.FieldGroup#Messi: {
    Label: 'Pricing',
    Data: [
        {
            $Type : 'UI.DataField',
            Value : GROSS_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            Value : NET_AMOUNT,
        },
        {
            $Type : 'UI.DataField',
            Value : TAX_AMOUNT,
        },
    ],
},
UI.FieldGroup#Neymar:{
    Label: 'Status Info',
    Data: [
        {
            $Type : 'UI.DataField',
            Value : CURRENCY_code,
        },
           {
            $Type : 'UI.DataField',
            Value : OVERALL_STATUS,
        },
    ],
}
);

