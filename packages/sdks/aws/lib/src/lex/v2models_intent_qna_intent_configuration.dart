// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_qna_intent_configuration_bedrock_model_configuration.dart';
import 'v2models_intent_qna_intent_configuration_data_source_configuration.dart';

class const V2modelsIntentQnaIntentConfiguration({
  /// Configuration block for the Amazon Bedrock model to use for generating responses. See `bedrockModelConfiguration`.
  final pulumi.Input<
    V2modelsIntentQnaIntentConfigurationBedrockModelConfiguration?
  >?
  bedrockModelConfiguration,

  /// Configuration block for the data sources to use for the QnA intent. Only one data source (Bedrock Knowledge Base, Kendra, or OpenSearch) can be specified. See `dataSourceConfiguration`.
  final pulumi.Input<
    V2modelsIntentQnaIntentConfigurationDataSourceConfiguration?
  >?
  dataSourceConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bedrockModelConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentQnaIntentConfigurationBedrockModelConfiguration,
            Map<String, dynamic>
          >(bedrockModelConfiguration, (value) => value.toMap()),
      'dataSourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentQnaIntentConfigurationDataSourceConfiguration,
            Map<String, dynamic>
          >(dataSourceConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bedrockModelConfiguration: pulumi.decodeOptionalObjectInput(
        map['bedrockModelConfiguration'],
        V2modelsIntentQnaIntentConfigurationBedrockModelConfiguration.fromMap,
      ),
      dataSourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['dataSourceConfiguration'],
        V2modelsIntentQnaIntentConfigurationDataSourceConfiguration.fromMap,
      ),
    );
  }
}
