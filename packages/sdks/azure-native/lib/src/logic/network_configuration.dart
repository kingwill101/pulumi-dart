// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_service_environment_access_endpoint.dart';
import 'resource_reference.dart';

/// The network configuration.
class const NetworkConfiguration({
  /// The access endpoint.
  final pulumi.Input<IntegrationServiceEnvironmentAccessEndpoint?>?
  accessEndpoint,

  /// The subnets.
  final pulumi.Input<List<ResourceReference>?>? subnets,

  /// Gets the virtual network address space.
  final pulumi.Input<String?>? virtualNetworkAddressSpace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationServiceEnvironmentAccessEndpoint,
            Map<String, dynamic>
          >(accessEndpoint, (value) => value.toMap()),
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceReference>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReference,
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
        IntegrationServiceEnvironmentAccessEndpoint.fromMap,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, ResourceReference.fromMap),
      ),
      virtualNetworkAddressSpace: pulumi.decodeOptionalInput(
        map['virtualNetworkAddressSpace'],
        pulumi.decodeString,
      ),
    );
  }
}
