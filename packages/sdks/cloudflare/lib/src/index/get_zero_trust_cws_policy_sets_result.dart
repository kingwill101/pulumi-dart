// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_policy_sets_result_policy.dart';

class const GetZeroTrustCwsPolicySetsResult({
  required final pulumi.Input<String> createdAt,

  /// Optional free-form description.
  required final pulumi.Input<String> description,

  /// IDs of workloads that exclude matching requests. Exclusions take precedence.
  required final pulumi.Input<List<String>> excludeWorkloadIds,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,

  /// IDs of workloads that include matching requests. Empty includes all requests before exclusions.
  required final pulumi.Input<List<String>> includeWorkloadIds,

  /// Human-readable name; unique per account
  required final pulumi.Input<String> name,

  /// Member policies and their per-membership enforcement mode
  required final pulumi.Input<List<GetZeroTrustCwsPolicySetsResultPolicy>>
  policies,

  /// Tags attached to this policy set
  required final pulumi.Input<Map<String, String>> tags,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'excludeWorkloadIds': excludeWorkloadIds,
      'id': id,
      'includeWorkloadIds': includeWorkloadIds,
      'name': name,
      'policies':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustCwsPolicySetsResultPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustCwsPolicySetsResultPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': tags,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      excludeWorkloadIds: pulumi.decodeInput(
        map['excludeWorkloadIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      includeWorkloadIds: pulumi.decodeInput(
        map['includeWorkloadIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCwsPolicySetsResultPolicy.fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
