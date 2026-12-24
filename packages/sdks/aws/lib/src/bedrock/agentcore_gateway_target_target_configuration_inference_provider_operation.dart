// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_inference_provider_operation_model.dart';

class const AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperation({
  /// List of models supported for this operation. See `model` Block below.
  final pulumi.Input<
    List<
      AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperationModel
    >?
  >?
  models,

  /// Request path for this operation (for example, `/v1/messages` or `/v1/responses`).
  required final pulumi.Input<String> path,

  /// Provider path to forward requests to, if it differs from the request path. For example, `/anthropic/v1/messages` when the provider expects a different path than the client-facing `/v1/messages`.
  final pulumi.Input<String?>? providerPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'models':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperationModel
            >,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperationModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': path,
      'providerPath': ?providerPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayTargetTargetConfigurationInferenceProviderOperationModel
              .fromMap,
        ),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      providerPath: pulumi.decodeOptionalInput(
        map['providerPath'],
        pulumi.decodeString,
      ),
    );
  }
}
