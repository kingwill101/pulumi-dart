// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_backend_address.dart';
import 'logical_network_arm_reference.dart';
import 'virtual_network_arm_reference.dart';

/// Backend address pool for the load balancer.
class const BackendAddressPoolProperties({
  /// List of backend addresses for the backend pool
  final pulumi.Input<List<LoadBalancerBackendAddress>?>?
  loadBalancerBackendAddresses,

  /// Reference to the logical network for this backend pool. Mutually exclusive with virtualNetwork
  final pulumi.Input<LogicalNetworkArmReference?>? logicalNetwork,

  /// Reference to the virtual network for this backend pool. Mutually exclusive with logicalNetwork
  final pulumi.Input<VirtualNetworkArmReference?>? virtualNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerBackendAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerBackendAddress>,
            List<Map<String, dynamic>>
          >(
            loadBalancerBackendAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerBackendAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logicalNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            LogicalNetworkArmReference,
            Map<String, dynamic>
          >(logicalNetwork, (value) => value.toMap()),
      'virtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkArmReference,
            Map<String, dynamic>
          >(virtualNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerBackendAddresses: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddresses'],
        (value) =>
            pulumi.decodeObjectList(value, LoadBalancerBackendAddress.fromMap),
      ),
      logicalNetwork: pulumi.decodeOptionalObjectInput(
        map['logicalNetwork'],
        LogicalNetworkArmReference.fromMap,
      ),
      virtualNetwork: pulumi.decodeOptionalObjectInput(
        map['virtualNetwork'],
        VirtualNetworkArmReference.fromMap,
      ),
    );
  }
}
