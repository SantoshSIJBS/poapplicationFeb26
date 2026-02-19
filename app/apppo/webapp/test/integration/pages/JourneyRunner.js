sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"apppo/test/integration/pages/PurchaseOrderSList",
	"apppo/test/integration/pages/PurchaseOrderSObjectPage",
	"apppo/test/integration/pages/PurcahseItemSObjectPage"
], function (JourneyRunner, PurchaseOrderSList, PurchaseOrderSObjectPage, PurcahseItemSObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('apppo') + '/test/flpSandbox.html#apppo-tile',
        pages: {
			onThePurchaseOrderSList: PurchaseOrderSList,
			onThePurchaseOrderSObjectPage: PurchaseOrderSObjectPage,
			onThePurcahseItemSObjectPage: PurcahseItemSObjectPage
        },
        async: true
    });

    return runner;
});

