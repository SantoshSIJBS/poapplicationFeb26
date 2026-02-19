const { transaction } = require("@sap/cds");

module.exports = cds.service.impl (
    async function() {
        // Step - 1 : Get the obejct of entities from the Odata Service
        let { EmployeeService, PurchaseOrderS } = this.entities ;

        // Step - 2 : Define a generic handler for the pre-checks
        this.before('UPDATE', EmployeeService,  (request, response) => {
            console.log("Salary : ", request.data.salary);
            if(parseFloat(request.data.salary) >= 100000) {
                request.error(500,"Please get the approval from your line manager.");
            }
        })

        // Custom Function
        this.on('getAllHighestPaidEmployees', async(request, response) => {
            try {
                // Step-1 : Instantiate the object for transaction
                const trans = cds.tx(request);

                // Step-2 : Read employee service using the transaction
                const reply = await trans.read(EmployeeService).orderBy({
                    salary : 'desc'
                }).limit(10);

                // Step-3 : Return the response from the database
                return reply ;
            } catch (error) {
                return "Error : " + error.toString();
            }
        });

        // Instance Bounded Action
        this.on('discountPrice', async(request,response) => {
            try{
                const ID = request.params[0] ;
                // Transaction object was instatiated
                const transaction = cds.tx(request);

                await transaction.update(PurchaseOrderS).with({
                    GROSS_AMOUNT : {'-=' : 1000},
                    NET_AMOUNT : {'-=' : 800},
                    TAX_AMOUNT : {'-=' : 200}
                }).where(ID)
                
            } catch(error) {
                return "Error : " + error.toString();
            }
        });

        this.on('largestOrder', async(request, response) => {
            try {
                const transaction = cds.tx(request) ;

                const reply = await transaction.read(PurchaseOrderS).orderBy({
                    GROSS_AMOUNT : 'desc'
                }).limit(5);

                return reply ;
            } catch (error) {
                return "Error : " + error.toString();
            }
        });
})