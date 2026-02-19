using { ibm.sd.poapp.db as db } from '../db/datamodel';

service CatalogService {

    entity EmployeeService as projection on db.master.employees;

    entity AddressService as projection on db.master.address ;

    entity BusinessPartnerService as projection on db.master.businesspartner ;

    entity PurcahseItemS as projection on db.transaction.purchaseitems;

    entity PurchaseOrderS as projection on db.transaction.purchaseorder {
        *,
        case OVERALL_STATUS
            when 'N' then 'New'
            when 'P' then 'Pending'
            when 'C' then 'Cancelled'
            else 'Completed'
        end as OST : String(15) @(title : '{i18n>OVERALL_STATUS}'),
        case OVERALL_STATUS
            when 'N' then 3
            when 'P' then 1
            when 'C' then 2
            else 3
        end as OSC : Integer,
        case LIFECYCLE_STATUS
            when 'N' then 'Not Started'
            when 'S' then 'Started'
            when 'P' then 'Payment Completed'
            else 'Returned'
        end as LST : String(15) @(title : '{i18n>LIFECYCLE_STATUS}'),
        case LIFECYCLE_STATUS
            when 'N' then 3
            when 'S' then 1
            when 'P' then 2
            else 3
        end as LSC : Integer
    } actions {
        @cds.odata.bindingparameter.name: 'DP'
        @Common.SideEffects : {
            TargetProperties: ['DP/GROSS_AMOUNT']
        }
        action discountPrice();
        function largestOrder() returns array of PurchaseOrderS ;
    }
    // Custom handler to get all the highest paid employees information
    // Declaration - Custom Handler
    function getAllHighestPaidEmployees() returns array of EmployeeService ;

// @require - authenicated-user
}