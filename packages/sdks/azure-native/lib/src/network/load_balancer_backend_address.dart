// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Load balancer backend addresses.
class const LoadBalancerBackendAddress({
  /// A list of administrative states which once set can override health probe so that Load Balancer will always forward new connections to backend, or deny new connections and reset existing connections.
  final pulumi.Input<dynamic>? adminState,

  /// IP Address belonging to the referenced virtual network.
  final pulumi.Input<String?>? ipAddress,

  /// Reference to the frontend ip address configuration defined in regional loadbalancer.
  final pulumi.Input<SubResource?>? loadBalancerFrontendIPConfiguration,

  /// Name of the backend address.
  final pulumi.Input<String?>? name,

  /// Reference to an existing subnet.
  final pulumi.Input<SubResource?>? subnet,

  /// Reference to an existing virtual network.
  final pulumi.Input<SubResource?>? virtualNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminState': ?adminState,
      'ipAddress': ?ipAddress,
      'loadBalancerFrontendIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(loadBalancerFrontendIPConfiguration, (value) => value.toMap()),
      'name': ?name,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'virtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminState: pulumi.decodeOptionalInput(
        map['adminState'],
        (value) => value,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      loadBalancerFrontendIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['loadBalancerFrontendIPConfiguration'],
        SubResource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubResource.fromMap,
      ),
      virtualNetwork: pulumi.decodeOptionalObjectInput(
        map['virtualNetwork'],
        SubResource.fromMap,
      ),
    );
  }
}
