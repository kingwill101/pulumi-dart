// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_wrr_policy_wrr_policy_item_response.dart';

/// Configures a RRSetRoutingPolicy that routes in a weighted round robin fashion.
class const RRSetRoutingPolicyWrrPolicyResponse({
  required final pulumi.Input<
    List<RRSetRoutingPolicyWrrPolicyWrrPolicyItemResponse>
  >
  items,
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          pulumi.Input.mapInputValue<
            List<RRSetRoutingPolicyWrrPolicyWrrPolicyItemResponse>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  RRSetRoutingPolicyWrrPolicyWrrPolicyItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          RRSetRoutingPolicyWrrPolicyWrrPolicyItemResponse.fromMap,
        ),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
