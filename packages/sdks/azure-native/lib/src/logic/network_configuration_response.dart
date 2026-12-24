// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_service_environment_access_endpoint_response.dart';
import 'resource_reference_response.dart';

/// The network configuration.
class const NetworkConfigurationResponse({
  /// The access endpoint.
  final pulumi.Input<IntegrationServiceEnvironmentAccessEndpointResponse?>?
  accessEndpoint,

  /// The subnets.
  final pulumi.Input<List<ResourceReferenceResponse>?>? subnets,

  /// Gets the virtual network address space.
  final pulumi.Input<String?>? virtualNetworkAddressSpace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationServiceEnvironmentAccessEndpointResponse,
            Map<String, dynamic>
          >(accessEndpoint, (value) => value.toMap()),
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetworkAddressSpace': ?virtualNetworkAddressSpace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpoint: pulumi.decodeOptionalObjectInput(
        map['accessEndpoint'],
        IntegrationServiceEnvironmentAccessEndpointResponse.fromMap,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      virtualNetworkAddressSpace: pulumi.decodeOptionalInput(
        map['virtualNetworkAddressSpace'],
        pulumi.decodeString,
      ),
    );
  }
}
