// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_discovery_settings_response.dart';

/// HealthModel properties
class const HealthModelPropertiesResponse({
  /// The data plane endpoint for interacting with health data
  required final pulumi.Input<String> dataplaneEndpoint,

  /// Configure to automatically discover entities from a given scope, such as a Service Group. The discovered entities will be linked to the root entity of the health model.
  final pulumi.Input<ModelDiscoverySettingsResponse?>? discovery,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataplaneEndpoint': dataplaneEndpoint,
      'discovery':
          ?pulumi.Input.mapOptionalInputValue<
            ModelDiscoverySettingsResponse,
            Map<String, dynamic>
          >(discovery, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataplaneEndpoint: pulumi.decodeInput(
        map['dataplaneEndpoint'],
        pulumi.decodeString,
      ),
      discovery: pulumi.decodeOptionalObjectInput(
        map['discovery'],
        ModelDiscoverySettingsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
