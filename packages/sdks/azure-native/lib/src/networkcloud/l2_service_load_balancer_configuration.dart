// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_address_pool.dart';

class const L2ServiceLoadBalancerConfiguration({
  /// The list of pools of IP addresses that can be allocated to load balancer services.
  final pulumi.Input<List<IpAddressPool>?>? ipAddressPools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpAddressPool>,
            List<Map<String, dynamic>>
          >(
            ipAddressPools,
            (value) =>
                pulumi.Input.encodeList<IpAddressPool, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressPools: pulumi.decodeOptionalInput(
        map['ipAddressPools'],
        (value) => pulumi.decodeObjectList(value, IpAddressPool.fromMap),
      ),
    );
  }
}
