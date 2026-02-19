// As per the SAP Standards, the namespace should contain <Company name>.<Functioanal Entity>.<Application Name>
namespace ibm.sd.poapp.common;


// Step-1 : Declaration of Built-in type
using {Currency} from '@sap/cds/common';


// Custom Reusable Types
type Guid        : String(32);
type PhoneNumber : String(32);
type Name        : String(32);
type PostalN     : String(12);
type Email       : String(255);

// Custom Reusable Type with Enumerator
type Gender      : String(1) enum {
    male = 'M';
    female = 'F';
    undisclosed = 'U'
}

// Custom Reusable Type for the Amount
type AmountT     : Decimal(10, 2) @(
    Semantics.amount.currencyCode: 'CURRENCY_CODE',
    sap.unit                     : 'CURRENCY_CODE'
);

// Reusable Aspect - Group of Fields(Structures in ABAP)
aspect Amount : {
    // Step-2 : Consuming Built-in Datatype
    CURRENCY     : Currency @(title: '{i18n>CURRENCY_CODE}');
    GROSS_AMOUNT : AmountT  @(title: '{i18n>GROSS_AMOUNT}');
    NET_AMOUNT   : AmountT  @(title: '{i18n>NET_AMOUNT}');
    TAX_AMOUNT   : AmountT  @(title: '{i18n>TAX_AMOUNT}');
}

// Reusable Aspect - Group of Fields(Structures in ABAP)
aspect Address : {
    STREET   : Name    @(title: '{i18n>STREET}');
    POSTAL   : PostalN @(title: '{i18n>POSTAL}');
    CITY     : Name    @(title: '{i18n>CITY}');
    COUNTRY  : Name    @(title: '{i18n>COUNTRY}');
    BUILDING : Name    @(title: '{i18n>BUILDING}');
}
