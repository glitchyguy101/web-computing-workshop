# Day 18 - Data Pipelines and S3 CI/CD

## Workshop Minutes

- Built a micro ETL pipeline to fetch currency exchange rates, transform the response, store the results in Amazon S3, and send an email notification.
- Explained data pipelines and the Data Engineering domain.
- Discussed how organizations use data for business value and insights.
- Introduced common roles in the data and analytics domain.
- Uploaded a basic static website to Amazon S3 and then configured GitHub Actions deployment automation.
- Explained CI/CD principles and the benefits of consistent, automated software delivery.

## Shared Files

- [Currency Rates Sample](./currency-rates.js) - Fetches the exchange-rate API response and formats selected currencies.
- [Currency Rates ETL Pipeline](./currency-rates-etl-pipeline.js) - Transforms the rates, writes a dated JSON object to S3, and publishes an SNS notification.
- [S3 GitHub Actions Workflow](./deploy-s3.yml) - Builds, tests, deploys, and reports status for the static website.
- [Static Website](../project-static-website-cicd/index.html) - The website deployed to the S3 bucket.

## Currency Exchange ETL Pipeline

The pipeline uses the public ExchangeRate API, selects USD, GBP, SGD, AED, and JPY, calculates the INR values, and stores the transformed output in Amazon S3.

Before running the Lambda function:

1. Create an S3 bucket and replace `bucketName` in `currency-rates-etl-pipeline.js`.
2. Add the AWS SDK S3 and SNS dependencies to the Lambda deployment package or Lambda Node.js runtime.
3. Create an SNS topic and replace `TopicArn` with the deployed topic ARN.
4. Add an IAM execution role with `s3:PutObject` and `sns:Publish` permissions.
5. Deploy the function and add the required trigger, if scheduled execution is needed.

## Static Website Deployment

The GitHub Actions workflow is triggered by changes to the static website directory or workflow file. It validates the project, checks that `index.html` exists and is not empty, synchronizes the files to S3, and publishes a deployment summary.

Configure these GitHub Actions secrets:

- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_REGION`
- `S3_BUCKET_NAME`