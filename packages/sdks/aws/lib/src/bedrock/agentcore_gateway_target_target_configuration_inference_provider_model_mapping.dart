// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_inference_provider_model_mapping_provider_prefix.dart';

class const AgentcoreGatewayTargetTargetConfigurationInferenceProviderModelMapping({
  /// Provider prefix configuration used for model ID translation. See `providerPrefix` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationInferenceProviderModelMappingProviderPrefix?
  >?
  providerPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'providerPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationInferenceProviderModelMappingProviderPrefix,
            Map<String, dynamic>
          >(providerPrefix, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providerPrefix: pulumi.decodeOptionalObjectInput(
        map['providerPrefix'],
        AgentcoreGatewayTargetTargetConfigurationInferenceProviderModelMappingProviderPrefix
            .fromMap,
      ),
    );
  }
}
