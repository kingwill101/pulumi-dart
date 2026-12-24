// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_custom_document_enrichment_configuration_inline_configuration_condition.dart';
import 'data_source_custom_document_enrichment_configuration_inline_configuration_target.dart';

class const DataSourceCustomDocumentEnrichmentConfigurationInlineConfiguration({
  /// Configuration of the condition used for the target document attribute or metadata field when ingesting documents into Amazon Kendra. See condition.
  final pulumi.Input<
    DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationCondition?
  >?
  condition,

  /// `TRUE` to delete content if the condition used for the target attribute is met.
  final pulumi.Input<bool?>? documentContentDeletion,

  /// Configuration of the target document attribute or metadata field when ingesting documents into Amazon Kendra. You can also include a value. Detailed below.
  final pulumi.Input<
    DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationTarget?
  >?
  target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'documentContentDeletion': ?documentContentDeletion,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationCondition
            .fromMap,
      ),
      documentContentDeletion: pulumi.decodeOptionalInput(
        map['documentContentDeletion'],
        pulumi.decodeBool,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationTarget
            .fromMap,
      ),
    );
  }
}
