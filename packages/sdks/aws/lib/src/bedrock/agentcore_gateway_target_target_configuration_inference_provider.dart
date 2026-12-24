// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_inference_provider_model_mapping.dart';
import 'agentcore_gateway_target_target_configuration_inference_provider_operation.dart';

class const AgentcoreGatewayTargetTargetConfigurationInferenceProvider({
  /// HTTPS endpoint of the inference provider that the gateway forwards requests to.
  required final pulumi.Input<String> endpoint,

  /// Configuration that translates client-facing model IDs to the model IDs expected by the provider. See `modelMapping` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationInferenceProviderModelMapping?
  >?
  modelMapping,

  /// List of per-operation configurations that map request paths to the models supported for each operation. See `operation` below.
  final pulumi.Input<
    List<AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperation>?
  >?
  operations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'modelMapping':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationInferenceProviderModelMapping,
            Map<String, dynamic>
          >(modelMapping, (value) => value.toMap()),
      'operations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperation
            >,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      modelMapping: pulumi.decodeOptionalObjectInput(
        map['modelMapping'],
        AgentcoreGatewayTargetTargetConfigurationInferenceProviderModelMapping
            .fromMap,
      ),
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperation
              .fromMap,
        ),
      ),
    );
  }
}
