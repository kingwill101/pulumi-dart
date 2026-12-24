// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_load_balancer_options_port_range.dart';

class const EndpointLoadBalancerOptions({
  /// ARN of the load balancer.
  final pulumi.Input<String?>? loadBalancerArn,

  /// IP port number.
  final pulumi.Input<int?>? port,

  /// Port ranges. See below.
  final pulumi.Input<List<EndpointLoadBalancerOptionsPortRange>?>? portRanges,

  /// IP protocol.
  final pulumi.Input<String?>? protocol,

  /// IDs of the subnets.
  final pulumi.Input<List<String>?>? subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerArn': ?loadBalancerArn,
      'port': ?port,
      'portRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointLoadBalancerOptionsPortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointLoadBalancerOptionsPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': ?protocol,
      'subnetIds': ?subnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerArn: pulumi.decodeOptionalInput(
        map['loadBalancerArn'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointLoadBalancerOptionsPortRange.fromMap,
        ),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
