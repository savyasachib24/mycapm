
using { mycapm.myviews } from '../db/CDSView';
using { mycapm.db.master, mycapm.db.transaction } from '../db/data-module';

service CatalogService @(path: 'CatalogService', requires: 'authenticated-user') {

    entity EmployeeSet
        @(restrict: [
            { grant: ['READ'], to: 'Display', Where: (bankName = $user.BankName) },
            { grant: ['WRITE'], to: 'Edit' }
        ])
        as projection on master.employees;

    entity BusinessPartnerSet
        as projection on master.businesspartner;

    entity AddressSet
        @(restrict: [
            { grant: ['READ'], to: 'Display', Where: (COUNTRY = $user.Country) }
        ])
        as projection on master.address;

    // Purchase Orders using database-level POStatusView
    entity POs as projection on myviews.CDSView.POStatusView
    actions {
        action boost() returns POs;
    };

    entity POItems
        as projection on transaction.poitems;

    entity ProductSet
        as projection on myviews.CDSView.ProductView;
}
