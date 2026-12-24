// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_scheduling_policy_fair_share_policy.dart';

/// Result data returned by getSchedulingPolicy.
class const GetSchedulingPolicyResult({
  final String? arn,

  /// Fair share policy block of the scheduling policy. The `fairSharePolicy` block is documented below.
  final List<GetSchedulingPolicyFairSharePolicy>? fairSharePolicies,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the scheduling policy.
  final String? name,
  final String? region,

  /// Key-value map of resource tags
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'fairSharePolicies': ?switch (fairSharePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSchedulingPolicyFairSharePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      fairSharePolicies: pulumi.decodeOptional(
        map['fairSharePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSchedulingPolicyFairSharePolicy.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
