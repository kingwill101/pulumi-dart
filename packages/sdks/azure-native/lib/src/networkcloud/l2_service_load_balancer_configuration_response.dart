// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_address_pool_response.dart';

class const L2ServiceLoadBalancerConfigurationResponse({
  /// The list of pools of IP addresses that can be allocated to load balancer services.
  final pulumi.Input<List<IpAddressPoolResponse>?>? ipAddressPools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpAddressPoolResponse>,
            List<Map<String, dynamic>>
          >(
            ipAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  IpAddressPoolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressPools: pulumi.decodeOptionalInput(
        map['ipAddressPools'],
        (value) =>
            pulumi.decodeObjectList(value, IpAddressPoolResponse.fromMap),
      ),
    );
  }
}
