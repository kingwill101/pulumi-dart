// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_qna_intent_configuration_data_source_configuration_opensearch_configuration_exact_response_fields.dart';

class const V2modelsIntentQnaIntentConfigurationDataSourceConfigurationOpensearchConfiguration({
  /// Endpoint of the OpenSearch domain.
  required final pulumi.Input<String> domainEndpoint,

  /// Whether to return exact responses from OpenSearch. Defaults to `false`.
  final pulumi.Input<bool?>? exactResponse,

  /// Configuration block for exact response fields. See `exactResponseFields`.
  final pulumi.Input<
    V2modelsIntentQnaIntentConfigurationDataSourceConfigurationOpensearchConfigurationExactResponseFields?
  >?
  exactResponseFields,

  /// List of fields to include in the response.
  final pulumi.Input<List<String>?>? includeFields,

  /// Name of the OpenSearch index.
  required final pulumi.Input<String> indexName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainEndpoint': domainEndpoint,
      'exactResponse': ?exactResponse,
      'exactResponseFields':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentQnaIntentConfigurationDataSourceConfigurationOpensearchConfigurationExactResponseFields,
            Map<String, dynamic>
          >(exactResponseFields, (value) => value.toMap()),
      'includeFields': ?includeFields,
      'indexName': indexName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainEndpoint: pulumi.decodeInput(
        map['domainEndpoint'],
        pulumi.decodeString,
      ),
      exactResponse: pulumi.decodeOptionalInput(
        map['exactResponse'],
        pulumi.decodeBool,
      ),
      exactResponseFields: pulumi.decodeOptionalObjectInput(
        map['exactResponseFields'],
        V2modelsIntentQnaIntentConfigurationDataSourceConfigurationOpensearchConfigurationExactResponseFields
            .fromMap,
      ),
      includeFields: pulumi.decodeOptionalInput(
        map['includeFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      indexName: pulumi.decodeInput(map['indexName'], pulumi.decodeString),
    );
  }
}
