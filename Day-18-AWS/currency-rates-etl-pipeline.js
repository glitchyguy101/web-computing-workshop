// Import S3Client to connect to Amazon S3.
// Import PutObjectCommand to upload objects to S3.

import {S3Client,PutObjectCommand} from "@aws-sdk/client-s3";
import { SNSClient, PublishCommand } from "@aws-sdk/client-sns";

// Create S3 client
const s3 = new S3Client({});
// Create SNS client
const snsClient = new SNSClient({ region: "ap-south-1" });

// S3 bucket name
const bucketName = "";

export const handler = async (event) => {
  const response = await fetch("https://open.er-api.com/v6/latest/INR");
  const data = await response.json();

  const currencies = ["USD", "GBP", "SGD", "AED", "JPY"];
  let result = []
  console.log('Fetching rates for currencies.')
  for (let currency of currencies) {
    const rate = 1 / data.rates[currency];

    // console.log(`${currency}: INR ${rate.toFixed(2)}`);
    result.push({
      currency: currency,
      rate: `INR ${rate.toFixed(2)}`
    });
  }
  // Get current date and time
  const now = new Date();
  const year = now.getFullYear();
  const month = String(now.getMonth() + 1).padStart(2, "0");
  const day = String(now.getDate()).padStart(2, "0");

  // Generate time suffix (hhmmss)
  const hours = String(now.getHours()).padStart(2, "0");
  const minutes = String(now.getMinutes()).padStart(2, "0");
  const seconds = String(now.getSeconds()).padStart(2, "0");

  // Construct S3 object key
  const fileName = `currency-rates-${hours}${minutes}${seconds}.json`;

  const s3Key = `${year}/${month}/${day}/${fileName}`;
  // Save JSON file to S3
  const command = new PutObjectCommand({
    Bucket: bucketName,
    Key: s3Key,
    Body: JSON.stringify(result, null, 2),
    ContentType: "application/json"
  });

  await s3.send(command);
// Send SNS notification
  const cmd = new PublishCommand({
    Message: `Currency Rates ETL pipeline execution was successful.
    Below are the current exchange rates.
    
    ${JSON.stringify(result, null, 2)}
    `,
    Subject: "Currency Rates pipeline",
    TopicArn: "arn:aws:sns:ap-south-1:500292235514:currency-rates-etl",
  });
  
  const r = await snsClient.send(cmd);
  return result;

};
