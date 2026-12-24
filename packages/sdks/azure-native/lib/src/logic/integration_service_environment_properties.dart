// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_endpoints_configuration.dart';
import 'integration_service_environmen_encryption_configuration.dart';
import 'network_configuration.dart';

/// The integration service environment properties.
class const IntegrationServiceEnvironmentProperties({
  /// The encryption configuration.
  final pulumi.Input<IntegrationServiceEnvironmenEncryptionConfiguration?>?
  encryptionConfiguration,

  /// The endpoints configuration.
  final pulumi.Input<FlowEndpointsConfiguration?>? endpointsConfiguration,

  /// Gets the tracking id.
  final pulumi.Input<String?>? integrationServiceEnvironmentId,

  /// The network configuration.
  final pulumi.Input<NetworkConfiguration?>? networkConfiguration,

  /// The provisioning state.
  final pulumi.Input<dynamic>? provisioningState,

  /// The integration service environment state.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationServiceEnvironmenEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'endpointsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FlowEndpointsConfiguration,
            Map<String, dynamic>
          >(endpointsConfiguration, (value) => value.toMap()),
      'integrationServiceEnvironmentId': ?integrationServiceEnvironmentId,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        IntegrationServiceEnvironmenEncryptionConfiguration.fromMap,
      ),
      endpointsConfiguration: pulumi.decodeOptionalObjectInput(
        map['endpointsConfiguration'],
        FlowEndpointsConfiguration.fromMap,
      ),
      integrationServiceEnvironmentId: pulumi.decodeOptionalInput(
        map['integrationServiceEnvironmentId'],
        pulumi.decodeString,
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        NetworkConfiguration.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
