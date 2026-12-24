// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_policy_set_filter.dart';
import 'get_zero_trust_cws_policy_set_policy.dart';

/// Result data returned by getZeroTrustCwsPolicySet.
class const GetZeroTrustCwsPolicySetResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,
  final String? createdAt,

  /// Optional free-form description.
  final String? description,

  /// IDs of workloads that exclude matching requests. Exclusions take precedence.
  final List<String>? excludeWorkloadIds,
  final GetZeroTrustCwsPolicySetFilter? filter,

  /// ID of the policy set to retrieve
  final String? id,

  /// IDs of workloads that include matching requests. Empty includes all requests before exclusions.
  final List<String>? includeWorkloadIds,

  /// Human-readable name; unique per account
  final String? name,

  /// Member policies and their per-membership enforcement mode
  final List<GetZeroTrustCwsPolicySetPolicy>? policies,

  /// ID of the policy set to retrieve
  final String? policySetId,

  /// Tags attached to this policy set
  final Map<String, String>? tags,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'excludeWorkloadIds': ?excludeWorkloadIds,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'includeWorkloadIds': ?includeWorkloadIds,
      'name': ?name,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustCwsPolicySetPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policySetId': ?policySetId,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      excludeWorkloadIds: pulumi.decodeOptional(
        map['excludeWorkloadIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCwsPolicySetFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeWorkloadIds: pulumi.decodeOptional(
        map['includeWorkloadIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCwsPolicySetPolicy.fromMap,
        ),
      ),
      policySetId: pulumi.decodeOptional(
        map['policySetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
