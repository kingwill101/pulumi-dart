// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_wrr_policy_wrr_policy_item.dart';

/// Configures a RRSetRoutingPolicy that routes in a weighted round robin fashion.
class const RRSetRoutingPolicyWrrPolicy({
  final pulumi.Input<List<RRSetRoutingPolicyWrrPolicyWrrPolicyItem>?>? items,
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<RRSetRoutingPolicyWrrPolicyWrrPolicyItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  RRSetRoutingPolicyWrrPolicyWrrPolicyItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          RRSetRoutingPolicyWrrPolicyWrrPolicyItem.fromMap,
        ),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
