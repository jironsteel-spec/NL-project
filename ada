// The Back Door: one coffee shop, one year, two laws.
//
// In the Netherlands a coffee shop is allowed to sell cannabis and keep up to
// 500 grams in stock, but supplying that shop is still illegal. So every time
// the shelf runs low, a tolerated shop needs an illegal delivery.
//
// Usage: node back-door.js [grams sold per day]
// The sales figure is an example, not a statistic. The 500 gram limit is real.

const STOCK_LIMIT = 500;
const REORDER_AT = 100;
const DAYS = 365;

function runShop(gramsPerDay, supplyIsLegal) {
  let stock = STOCK_LIMIT;
  const year = { sold: 0, deliveries: 0, illegalDeliveries: 0 };

  for (let day = 0; day < DAYS; day++) {
    let demand = gramsPerDay * (day % 7 >= 5 ? 1.5 : 0.8); // weekends are busier
    while (demand > 0) {
      const sold = Math.min(demand, stock);
      demand -= sold;
      stock -= sold;
      year.sold += sold;
      if (stock <= REORDER_AT) {
        stock = STOCK_LIMIT;
        year.deliveries++;
        if (!supplyIsLegal) year.illegalDeliveries++;
      }
    }
  }
  return year;
}

const gramsPerDay = process.argv[2] === undefined ? 400 : Number(process.argv[2]);
if (!(gramsPerDay > 0 && gramsPerDay <= 100000)) {
  console.error("Give a number of grams per day between 1 and 100000, for example: node back-door.js 400");
  process.exit(1);
}

for (const [law, legal] of [["Today's law", false], ["Legal supply", true]]) {
  const y = runShop(gramsPerDay, legal);
  console.log(`\n${law}`);
  console.log(`  Sold at the front door, allowed:    ${(y.sold / 1000).toFixed(0)} kg`);
  console.log(`  Deliveries at the back door:        ${y.deliveries}`);
  console.log(`  Of those, against the law:          ${y.illegalDeliveries}`);
}
console.log("\nSame shop. Same customers. Same product. Only the law is different.\n");

