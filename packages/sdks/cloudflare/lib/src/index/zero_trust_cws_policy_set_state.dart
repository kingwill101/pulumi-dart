// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_cws_policy_set_policy.dart';

/// Input properties used for looking up and filtering ZeroTrustCwsPolicySet resources.
class const ZeroTrustCwsPolicySetState({
  /// Cloudflare account ID (32-character hexadecimal string)
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Optional free-form description.
  final pulumi.Input<String?>? description,

  /// Workload IDs that exclude matching requests. Exclusions take precedence.
  final pulumi.Input<List<String>?>? excludeWorkloadIds,

  /// Workload IDs that include matching requests. Empty or omitted includes all requests before exclusions.
  final pulumi.Input<List<String>?>? includeWorkloadIds,

  /// Name of the policy set
  final pulumi.Input<String?>? name,

  /// Policies to include with per-membership enforcement mode
  final pulumi.Input<List<ZeroTrustCwsPolicySetPolicy>?>? policies,

  /// Tags to attach. Keys are limited to 256 UTF-8 bytes and values to 1024 UTF-8 bytes.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'excludeWorkloadIds': ?excludeWorkloadIds,
      'includeWorkloadIds': ?includeWorkloadIds,
      'name': ?name,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustCwsPolicySetPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustCwsPolicySetPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      excludeWorkloadIds: pulumi.decodeOptionalInput(
        map['excludeWorkloadIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeWorkloadIds: pulumi.decodeOptionalInput(
        map['includeWorkloadIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustCwsPolicySetPolicy.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
