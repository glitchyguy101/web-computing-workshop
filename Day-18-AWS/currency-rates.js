

export const handler = async (event) => {
  const response = await fetch("https://open.er-api.com/v6/latest/INR");
  const data = await response.json();

  const currencies = ["USD", "GBP", "SGD", "AED", "JPY"];
  let result = []
  console.log('Fetching rates for currencies.')
  for (let currency of currencies) {
      const rate = 1 / data.rates[currency];
      // console.log(`${currency}: INR ${rate.toFixed(2)}`);
      result.push ({
        currency: currency,
        rate: `INR ${rate.toFixed(2)}`
      });
    }
return result;

};
