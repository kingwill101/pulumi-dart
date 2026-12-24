// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorExplicitResourceOrder({
  final pulumi.Input<List<String>?>? backendPoolHealthProbeIds,
  final pulumi.Input<List<String>?>? backendPoolIds,
  final pulumi.Input<List<String>?>? backendPoolLoadBalancingIds,
  final pulumi.Input<List<String>?>? frontendEndpointIds,
  final pulumi.Input<List<String>?>? routingRuleIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPoolHealthProbeIds': ?backendPoolHealthProbeIds,
      'backendPoolIds': ?backendPoolIds,
      'backendPoolLoadBalancingIds': ?backendPoolLoadBalancingIds,
      'frontendEndpointIds': ?frontendEndpointIds,
      'routingRuleIds': ?routingRuleIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPoolHealthProbeIds: pulumi.decodeOptionalInput(
        map['backendPoolHealthProbeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backendPoolIds: pulumi.decodeOptionalInput(
        map['backendPoolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backendPoolLoadBalancingIds: pulumi.decodeOptionalInput(
        map['backendPoolLoadBalancingIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      frontendEndpointIds: pulumi.decodeOptionalInput(
        map['frontendEndpointIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routingRuleIds: pulumi.decodeOptionalInput(
        map['routingRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
