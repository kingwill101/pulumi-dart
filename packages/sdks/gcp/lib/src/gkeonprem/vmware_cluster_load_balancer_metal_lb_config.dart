// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_load_balancer_metal_lb_config_address_pool.dart';

class const VMwareClusterLoadBalancerMetalLbConfig({
  /// AddressPools is a list of non-overlapping IP pools used by load balancer
  /// typed services. All addresses must be routable to load balancer nodes.
  /// IngressVIP must be included in the pools.
  /// Structure is documented below.
  required final pulumi.Input<
    List<VMwareClusterLoadBalancerMetalLbConfigAddressPool>
  >
  addressPools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPools':
          pulumi.Input.mapInputValue<
            List<VMwareClusterLoadBalancerMetalLbConfigAddressPool>,
            List<Map<String, dynamic>>
          >(
            addressPools,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareClusterLoadBalancerMetalLbConfigAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPools: pulumi.decodeInput(
        map['addressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareClusterLoadBalancerMetalLbConfigAddressPool.fromMap,
        ),
      ),
    );
  }
}
