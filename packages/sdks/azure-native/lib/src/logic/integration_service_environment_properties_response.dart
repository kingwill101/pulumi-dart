// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_endpoints_configuration_response.dart';
import 'integration_service_environmen_encryption_configuration_response.dart';
import 'network_configuration_response.dart';

/// The integration service environment properties.
class const IntegrationServiceEnvironmentPropertiesResponse({
  /// The encryption configuration.
  final pulumi.Input<
    IntegrationServiceEnvironmenEncryptionConfigurationResponse?
  >?
  encryptionConfiguration,

  /// The endpoints configuration.
  final pulumi.Input<FlowEndpointsConfigurationResponse?>?
  endpointsConfiguration,

  /// Gets the tracking id.
  final pulumi.Input<String?>? integrationServiceEnvironmentId,

  /// The network configuration.
  final pulumi.Input<NetworkConfigurationResponse?>? networkConfiguration,

  /// The provisioning state.
  final pulumi.Input<String?>? provisioningState,

  /// The integration service environment state.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationServiceEnvironmenEncryptionConfigurationResponse,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'endpointsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FlowEndpointsConfigurationResponse,
            Map<String, dynamic>
          >(endpointsConfiguration, (value) => value.toMap()),
      'integrationServiceEnvironmentId': ?integrationServiceEnvironmentId,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigurationResponse,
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
        IntegrationServiceEnvironmenEncryptionConfigurationResponse.fromMap,
      ),
      endpointsConfiguration: pulumi.decodeOptionalObjectInput(
        map['endpointsConfiguration'],
        FlowEndpointsConfigurationResponse.fromMap,
      ),
      integrationServiceEnvironmentId: pulumi.decodeOptionalInput(
        map['integrationServiceEnvironmentId'],
        pulumi.decodeString,
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        NetworkConfigurationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
