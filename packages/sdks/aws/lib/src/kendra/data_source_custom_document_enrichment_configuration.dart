// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_custom_document_enrichment_configuration_inline_configuration.dart';
import 'data_source_custom_document_enrichment_configuration_post_extraction_hook_configuration.dart';
import 'data_source_custom_document_enrichment_configuration_pre_extraction_hook_configuration.dart';

class const DataSourceCustomDocumentEnrichmentConfiguration({
  /// Configuration information to alter document attributes or metadata fields and content when ingesting documents into Amazon Kendra. Minimum number of `0` items. Maximum number of `100` items. Detailed below.
  final pulumi.Input<
    List<DataSourceCustomDocumentEnrichmentConfigurationInlineConfiguration>?
  >?
  inlineConfigurations,

  /// Configuration information for invoking a Lambda function in AWS Lambda on the structured documents with their metadata and text extracted. You can use a Lambda function to apply advanced logic for creating, modifying, or deleting document metadata and content. For more information, see [Advanced data manipulation](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html#advanced-data-manipulation). Detailed below.
  final pulumi.Input<
    DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfiguration?
  >?
  postExtractionHookConfiguration,

  /// Configuration information for invoking a Lambda function in AWS Lambda on the original or raw documents before extracting their metadata and text. You can use a Lambda function to apply advanced logic for creating, modifying, or deleting document metadata and content. For more information, see [Advanced data manipulation](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html#advanced-data-manipulation). Detailed below.
  final pulumi.Input<
    DataSourceCustomDocumentEnrichmentConfigurationPreExtractionHookConfiguration?
  >?
  preExtractionHookConfiguration,

  /// ARN of a role with permission to run `preExtractionHookConfiguration` and `postExtractionHookConfiguration` for altering document metadata and content during the document ingestion process. For more information, see [IAM roles for Amazon Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlineConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataSourceCustomDocumentEnrichmentConfigurationInlineConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            inlineConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  DataSourceCustomDocumentEnrichmentConfigurationInlineConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'postExtractionHookConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfiguration,
            Map<String, dynamic>
          >(postExtractionHookConfiguration, (value) => value.toMap()),
      'preExtractionHookConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceCustomDocumentEnrichmentConfigurationPreExtractionHookConfiguration,
            Map<String, dynamic>
          >(preExtractionHookConfiguration, (value) => value.toMap()),
      'roleArn': ?roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlineConfigurations: pulumi.decodeOptionalInput(
        map['inlineConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DataSourceCustomDocumentEnrichmentConfigurationInlineConfiguration
              .fromMap,
        ),
      ),
      postExtractionHookConfiguration: pulumi.decodeOptionalObjectInput(
        map['postExtractionHookConfiguration'],
        DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfiguration
            .fromMap,
      ),
      preExtractionHookConfiguration: pulumi.decodeOptionalObjectInput(
        map['preExtractionHookConfiguration'],
        DataSourceCustomDocumentEnrichmentConfigurationPreExtractionHookConfiguration
            .fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
