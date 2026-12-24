// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_endpoint_with_model_garden_deployment_endpoint_config_private_service_connect_config.dart';

class const AiEndpointWithModelGardenDeploymentEndpointConfig({
  /// If true, the endpoint will be exposed through a dedicated
  /// DNS [Endpoint.dedicated_endpoint_dns]. Your request to the dedicated DNS
  /// will be isolated from other users' traffic and will have better
  /// performance and reliability. Note: Once you enabled dedicated endpoint,
  /// you won't be able to send request to the shared DNS
  /// {region}-aiplatform.googleapis.com. The limitations will be removed soon.
  final pulumi.Input<bool?>? dedicatedEndpointEnabled,

  /// The user-specified display name of the endpoint. If not set, a
  /// default name will be used.
  final pulumi.Input<String?>? endpointDisplayName,

  /// The configuration for Private Service Connect (PSC).
  /// Structure is documented below.
  final pulumi.Input<
    AiEndpointWithModelGardenDeploymentEndpointConfigPrivateServiceConnectConfig?
  >?
  privateServiceConnectConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedEndpointEnabled': ?dedicatedEndpointEnabled,
      'endpointDisplayName': ?endpointDisplayName,
      'privateServiceConnectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiEndpointWithModelGardenDeploymentEndpointConfigPrivateServiceConnectConfig,
            Map<String, dynamic>
          >(privateServiceConnectConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedEndpointEnabled: pulumi.decodeOptionalInput(
        map['dedicatedEndpointEnabled'],
        pulumi.decodeBool,
      ),
      endpointDisplayName: pulumi.decodeOptionalInput(
        map['endpointDisplayName'],
        pulumi.decodeString,
      ),
      privateServiceConnectConfig: pulumi.decodeOptionalObjectInput(
        map['privateServiceConnectConfig'],
        AiEndpointWithModelGardenDeploymentEndpointConfigPrivateServiceConnectConfig
            .fromMap,
      ),
    );
  }
}
