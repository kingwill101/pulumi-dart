// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_custom_document_enrichment_configuration_post_extraction_hook_configuration_invocation_condition_condition_on_value.dart';

class const DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfigurationInvocationCondition({
  /// Identifier of the document attribute used for the condition. For example, `_source_uri` could be an identifier for the attribute or metadata field that contains source URIs associated with the documents. Amazon Kendra currently does not support `_document_body` as an attribute key used for the condition.
  required final pulumi.Input<String> conditionDocumentAttributeKey,

  /// Value used by the operator. For example, you can specify the value 'financial' for strings in the `_source_uri` field that partially match or contain this value. See condition_on_value.
  final pulumi.Input<
    DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfigurationInvocationConditionConditionOnValue?
  >?
  conditionOnValue,

  /// Condition operator. For example, you can use `Contains` to partially match a string. Valid Values: `GreaterThan` | `GreaterThanOrEquals` | `LessThan` | `LessThanOrEquals` | `Equals` | `NotEquals` | `Contains` | `NotContains` | `Exists` | `NotExists` | `BeginsWith`.
  required final pulumi.Input<String> operator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionDocumentAttributeKey': conditionDocumentAttributeKey,
      'conditionOnValue':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfigurationInvocationConditionConditionOnValue,
            Map<String, dynamic>
          >(conditionOnValue, (value) => value.toMap()),
      'operator': operator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionDocumentAttributeKey: pulumi.decodeInput(
        map['conditionDocumentAttributeKey'],
        pulumi.decodeString,
      ),
      conditionOnValue: pulumi.decodeOptionalObjectInput(
        map['conditionOnValue'],
        DataSourceCustomDocumentEnrichmentConfigurationPostExtractionHookConfigurationInvocationConditionConditionOnValue
            .fromMap,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
    );
  }
}
