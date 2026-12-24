// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_geo_policy_geo_policy_item_response_dns_v1beta2.dart';

/// Configures a RRSetRoutingPolicy that routes based on the geo location of the querying user.
class const RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2({
  /// Without fencing, if health check fails for all configured items in the current geo bucket, we failover to the next nearest geo bucket. With fencing, if health checking is enabled, as long as some targets in the current geo bucket are healthy, we return only the healthy targets. However, if all targets are unhealthy, we don't failover to the next nearest bucket; instead, we return all the items in the current bucket even when all targets are unhealthy.
  required final pulumi.Input<bool> enableFencing,

  /// The primary geo routing configuration. If there are multiple items with the same location, an error is returned instead.
  required final pulumi.Input<
    List<RRSetRoutingPolicyGeoPolicyGeoPolicyItemResponseDnsV1beta2>
  >
  items,
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableFencing': enableFencing,
      'items':
          pulumi.Input.mapInputValue<
            List<RRSetRoutingPolicyGeoPolicyGeoPolicyItemResponseDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  RRSetRoutingPolicyGeoPolicyGeoPolicyItemResponseDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableFencing: pulumi.decodeInput(
        map['enableFencing'],
        pulumi.decodeBool,
      ),
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          RRSetRoutingPolicyGeoPolicyGeoPolicyItemResponseDnsV1beta2.fromMap,
        ),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
