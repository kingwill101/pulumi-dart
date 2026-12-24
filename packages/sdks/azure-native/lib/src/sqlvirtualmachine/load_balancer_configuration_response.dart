// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_ipaddress_response.dart';

/// A load balancer configuration for an availability group listener.
class const LoadBalancerConfigurationResponse({
  /// Resource id of the load balancer.
  final pulumi.Input<String?>? loadBalancerResourceId,

  /// Private IP address.
  final pulumi.Input<PrivateIPAddressResponse?>? privateIpAddress,

  /// Probe port.
  final pulumi.Input<int?>? probePort,

  /// Resource id of the public IP.
  final pulumi.Input<String?>? publicIpAddressResourceId,

  /// List of the SQL virtual machine instance resource id's that are enrolled into the availability group listener.
  final pulumi.Input<List<String>?>? sqlVirtualMachineInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerResourceId': ?loadBalancerResourceId,
      'privateIpAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateIPAddressResponse,
            Map<String, dynamic>
          >(privateIpAddress, (value) => value.toMap()),
      'probePort': ?probePort,
      'publicIpAddressResourceId': ?publicIpAddressResourceId,
      'sqlVirtualMachineInstances': ?sqlVirtualMachineInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerResourceId: pulumi.decodeOptionalInput(
        map['loadBalancerResourceId'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalObjectInput(
        map['privateIpAddress'],
        PrivateIPAddressResponse.fromMap,
      ),
      probePort: pulumi.decodeOptionalInput(map['probePort'], pulumi.decodeInt),
      publicIpAddressResourceId: pulumi.decodeOptionalInput(
        map['publicIpAddressResourceId'],
        pulumi.decodeString,
      ),
      sqlVirtualMachineInstances: pulumi.decodeOptionalInput(
        map['sqlVirtualMachineInstances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
