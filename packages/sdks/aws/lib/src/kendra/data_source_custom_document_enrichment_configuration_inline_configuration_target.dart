// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_custom_document_enrichment_configuration_inline_configuration_target_target_document_attribute_value.dart';

class const DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationTarget({
  /// Identifier of the target document attribute or metadata field. For example, 'Department' could be an identifier for the target attribute or metadata field that includes the department names associated with the documents.
  final pulumi.Input<String?>? targetDocumentAttributeKey,

  /// Target value you want to create for the target attribute. For example, 'Finance' could be the target value for the target attribute key 'Department'. See target_document_attribute_value.
  final pulumi.Input<
    DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationTargetTargetDocumentAttributeValue?
  >?
  targetDocumentAttributeValue,

  /// `TRUE` to delete the existing target value for your specified target attribute key. You cannot create a target value and set this to `TRUE`. To create a target value (`TargetDocumentAttributeValue`), set this to `FALSE`.
  final pulumi.Input<bool?>? targetDocumentAttributeValueDeletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetDocumentAttributeKey': ?targetDocumentAttributeKey,
      'targetDocumentAttributeValue':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationTargetTargetDocumentAttributeValue,
            Map<String, dynamic>
          >(targetDocumentAttributeValue, (value) => value.toMap()),
      'targetDocumentAttributeValueDeletion':
          ?targetDocumentAttributeValueDeletion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetDocumentAttributeKey: pulumi.decodeOptionalInput(
        map['targetDocumentAttributeKey'],
        pulumi.decodeString,
      ),
      targetDocumentAttributeValue: pulumi.decodeOptionalObjectInput(
        map['targetDocumentAttributeValue'],
        DataSourceCustomDocumentEnrichmentConfigurationInlineConfigurationTargetTargetDocumentAttributeValue
            .fromMap,
      ),
      targetDocumentAttributeValueDeletion: pulumi.decodeOptionalInput(
        map['targetDocumentAttributeValueDeletion'],
        pulumi.decodeBool,
      ),
    );
  }
}
