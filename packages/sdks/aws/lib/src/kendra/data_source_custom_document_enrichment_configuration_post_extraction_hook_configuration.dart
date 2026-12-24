// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_custom_document_enrichment_configuration_post_extraction_hook_configuration_invocation_condition.dart';

class const DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfiguration({
  /// Condition used for when a Lambda function should be invoked. For example, you can specify a condition that if there are empty date-time values, then Amazon Kendra should invoke a function that inserts the current date-time. See invocation_condition.
  final pulumi.Input<
    DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfigurationInvocationCondition?
  >?
  invocationCondition,

  /// ARN of a Lambda Function that can manipulate your document metadata fields or attributes and content.
  required final pulumi.Input<String> lambdaArn,

  /// Stores the original, raw documents or the structured, parsed documents before and after altering them. For more information, see [Data contracts for Lambda functions](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html#cde-data-contracts-lambda).
  required final pulumi.Input<String> s3Bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'invocationCondition':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfigurationInvocationCondition,
            Map<String, dynamic>
          >(invocationCondition, (value) => value.toMap()),
      'lambdaArn': lambdaArn,
      's3Bucket': s3Bucket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      invocationCondition: pulumi.decodeOptionalObjectInput(
        map['invocationCondition'],
        DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfigurationInvocationCondition
            .fromMap,
      ),
      lambdaArn: pulumi.decodeInput(map['lambdaArn'], pulumi.decodeString),
      s3Bucket: pulumi.decodeInput(map['s3Bucket'], pulumi.decodeString),
    );
  }
}
