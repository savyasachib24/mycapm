sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"savya/po/savyapo/test/integration/pages/POsList.gen",
	"savya/po/savyapo/test/integration/pages/POsObjectPage.gen",
	"savya/po/savyapo/test/integration/pages/POItemsObjectPage.gen"
], function (JourneyRunner, POsListGenerated, POsObjectPageGenerated, POItemsObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('savya/po/savyapo') + '/test/flpSandbox.html#savyaposavyapo-tile',
        pages: {
			onThePOsListGenerated: POsListGenerated,
			onThePOsObjectPageGenerated: POsObjectPageGenerated,
			onThePOItemsObjectPageGenerated: POItemsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

