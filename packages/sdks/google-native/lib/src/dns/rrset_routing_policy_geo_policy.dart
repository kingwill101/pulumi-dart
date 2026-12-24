// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_geo_policy_geo_policy_item.dart';

/// Configures a RRSetRoutingPolicy that routes based on the geo location of the querying user.
class const RRSetRoutingPolicyGeoPolicy({
  /// Without fencing, if health check fails for all configured items in the current geo bucket, we failover to the next nearest geo bucket. With fencing, if health checking is enabled, as long as some targets in the current geo bucket are healthy, we return only the healthy targets. However, if all targets are unhealthy, we don't failover to the next nearest bucket; instead, we return all the items in the current bucket even when all targets are unhealthy.
  final pulumi.Input<bool?>? enableFencing,

  /// The primary geo routing configuration. If there are multiple items with the same location, an error is returned instead.
  final pulumi.Input<List<RRSetRoutingPolicyGeoPolicyGeoPolicyItem>?>? items,
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableFencing': ?enableFencing,
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<RRSetRoutingPolicyGeoPolicyGeoPolicyItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  RRSetRoutingPolicyGeoPolicyGeoPolicyItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableFencing: pulumi.decodeOptionalInput(
        map['enableFencing'],
        pulumi.decodeBool,
      ),
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          RRSetRoutingPolicyGeoPolicyGeoPolicyItem.fromMap,
        ),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
