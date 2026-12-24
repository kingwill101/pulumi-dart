// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_backend_address_pool.dart';

/// LoadBalancer the CG profile will use to interact with CGs in a backend pool
class const LoadBalancer({
  /// List of Load Balancer Backend Address Pools.
  final pulumi.Input<List<LoadBalancerBackendAddressPool>?>?
  backendAddressPools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerBackendAddressPool>,
            List<Map<String, dynamic>>
          >(
            backendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerBackendAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPools: pulumi.decodeOptionalInput(
        map['backendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerBackendAddressPool.fromMap,
        ),
      ),
    );
  }
}
