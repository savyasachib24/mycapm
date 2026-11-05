
module.exports = cds.service.impl(async function () {

    const { EmployeeSet, POs } = this.entities;

    this.before(['UPDATE', 'CREATE'], EmployeeSet, (req) => {

        console.log('it came:', JSON.stringify(req.data));

        if (Object.prototype.hasOwnProperty.call(req.data, 'salaryAccount')) {

            const salary = parseFloat(req.data.salaryAccount);

            if (!Number.isFinite(salary) || salary > 1000000) {
                req.error(400, 'Salary must be valid and cannot be above 1 million');
            }
        }
    });

    this.after('READ', EmployeeSet, (res) => {

        const employees = Array.isArray(res) ? res : [res];

        for (const employee of employees) {

            if (employee && employee.salaryAccount != null) {
                employee.salaryAccount =
                    Number(employee.salaryAccount) * 1.10;
            }
        }
    });

    // Get Most Expensive Purchase Order
    this.on('getMostExpensiveOrder', async (req) => {

        const tx = cds.tx(req);

        return tx.run(
            SELECT.from(POs)
                .orderBy({ Gross_Amount: 'desc' })
                .limit(1)
        );
    });

    // Boost Purchase Order
    this.on('boost', 'POs', async (req) => {

        if (!req.user.is('Editor')) {
            return req.reject(403, 'Editor role required');
        }

        if (!req.subject) {
            return req.reject(400, 'Purchase order context is missing');
        }

        const tx = cds.tx(req);

        const po = await tx.run(
            SELECT.one.from(req.subject)
        );

        if (!po) {
            return req.reject(404, 'Purchase order not found');
        }

        const currentAmount = Number(po.GROSS_AMOUNT);

        if (!Number.isFinite(currentAmount)) {
            return req.reject(400, 'Invalid gross amount');
        }

        const newAmount =
            Math.round(currentAmount * 1.10 * 100) / 100;

        // Update original database entity, not the calculated view
        await tx.run(
            UPDATE('mycapm.db.transaction.purchaseorder')
                .where({ NODE_KEY: po.NODE_KEY })
                .set({
                    GROSS_AMOUNT: newAmount
                })
        );

        return tx.run(
            SELECT.one.from(POs)
                .where({ NODE_KEY: po.NODE_KEY })
        );
    });

});
