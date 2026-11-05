
namespace mycapm.myviews;

using { mycapm.db.master, mycapm.db.transaction } from './data-module';

context CDSView {

    define view ![POWorklist] as
        select from transaction.purchaseorder {
            key PO_ID as ![PurchaseOrderId],
            key Items.PO_ITEM_POS as ![ItemPosition],
            PARTNER_GUID.BP_ID as ![PartnerGuid],
            PARTNER_GUID.COMPANY_NAME as ![CompanyName],
            Items.GROSS_AMOUNT as ![GrossAmount],
            Items.NET_AMOUNT as ![NetAmount],
            Items.TAX_AMOUNT as ![TaxAmount],
            Items.CURRENCY as ![CurrencyCode],
            OVERALL_STATUS as ![Status],
            Items.PRODUCT_GUID.CATEGORY as ![Category],
            Items.PRODUCT_GUID.DESCRIPTION as ![Description],
            PARTNER_GUID.ADDRESS_GUID.COUNTRY as ![Country],
            PARTNER_GUID.ADDRESS_GUID.CITY as ![City]
        };

    define view ![ProductHelpView] as
        select from master.product {
            @EndUserText.Label: [
                { language: 'EN', text: 'Product Id' },
                { language: 'FR', text: 'identifiant de produit' }
            ]
            PRODUCT_ID as ![ProductId],

            @EndUserText.Label: [
                { language: 'EN', text: 'Description' },
                { language: 'FR', text: 'la description' }
            ]
            DESCRIPTION as ![Description],

            @EndUserText.Label: [
                { language: 'EN', text: 'Category' },
                { language: 'FR', text: 'Catégorie' }
            ]
            CATEGORY as ![Category],

            PRICE as ![Price],
            CURRENCY_CODE as ![CurrencyCode],
            SUPLIER_GUID.COMPANY_NAME as ![SupplierName]
        };

    define view ![ItemView] as
        select from transaction.poitems {
            key PARENT_KEY.PARTNER_GUID.NODE_KEY as ![SupplierId],
            key PRODUCT_GUID.NODE_KEY as ![ProductKey],
            GROSS_AMOUNT as ![GrossAmount],
            NET_AMOUNT as ![NetAmount],
            TAX_AMOUNT as ![TaxAmount],
            CURRENCY as ![CurrencyCode],
            PARENT_KEY.OVERALL_STATUS as ![Status]
        };

    define view ![ProductView] as
        select from master.product
        mixin {
            PO_ITEMS: Association to many ItemView
                on PO_ITEMS.ProductKey = $projection.ProductId
        } into {
            NODE_KEY as ![ProductId],
            DESCRIPTION as ![ProductName],
            CATEGORY as ![Category],
            PRICE as ![Price],
            SUPLIER_GUID.BP_ID as ![SupplierId],
            SUPLIER_GUID.COMPANY_NAME as ![SupplierName],
            SUPLIER_GUID.ADDRESS_GUID.COUNTRY as ![Country],
            PO_ITEMS as ![To_Items]
        };

    define view CProductSalesAnalytics as
        select from ProductView {
            key ProductName,
            Country,
            round(sum(To_Items.GrossAmount), 2)
                as ![TotalPurchaseAmount] : Decimal(15,2),
            To_Items.CurrencyCode
        }
        group by ProductName, Country, To_Items.CurrencyCode;

    // NEW: Purchase Order Status View

    define view POStatusView as
        select from transaction.purchaseorder {
            key NODE_KEY,
            PO_ID,

            PARTNER_GUID,

            LIFECYCLE_STATUS,
            OVERALL_STATUS,

            CURRENCY,
            GROSS_AMOUNT,
            NET_AMOUNT,
            TAX_AMOUNT,

            // CASE 1: Status Text
            case OVERALL_STATUS
                when 'A' then 'Approved'
                when 'X' then 'Rejected'
                else 'Pending'
            end as OverAllStatusText : String(20),

            // CASE 2: Status Criticality
            case OVERALL_STATUS
                when 'A' then 3
                when 'X' then 1
                else 2
            end as IconColor : Integer,

            PARTNER_GUID.COMPANY_NAME as COMPANY_NAME,
            PARTNER_GUID.ADDRESS_GUID.COUNTRY as COUNTRY
        };
}
