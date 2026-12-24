// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_policy_find_one_by.dart';

/// Result data returned by getZeroTrustCwsPolicy.
class const GetZeroTrustCwsPolicyResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,
  final String? createdAt,

  /// Optional free-form description.
  final String? description,

  /// Non-function rule declared in rego*source. Evaluation uses data.\n\n*path&gt;.\n\n.
  final String? entrypoint,

  /// Filter expression that determines whether this policy applies. Maximum 4096 UTF-8 bytes.
  final String? filter,
  final GetZeroTrustCwsPolicyFindOneBy? findOneBy,

  /// ID of the policy to retrieve
  final String? id,

  /// Human-readable name; unique per account
  final String? name,

  /// Dotted path derived from rego_source. Begins with policy. and is unique per account.
  final String? packagePath,

  /// ID of the policy to retrieve
  final String? policyId,

  /// Inline Rego source with a package beginning with "policy." Maximum 16384 UTF-8 bytes.
  final String? regoSource,

  /// Tags attached to this policy
  final Map<String, String>? tags,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'entrypoint': ?entrypoint,
      'filter': ?filter,
      'findOneBy': ?findOneBy?.toMap(),
      'id': ?id,
      'name': ?name,
      'packagePath': ?packagePath,
      'policyId': ?policyId,
      'regoSource': ?regoSource,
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
      entrypoint: pulumi.decodeOptional(map['entrypoint'], pulumi.decodeString),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      findOneBy: pulumi.decodeNullableObject(
        map['findOneBy'],
        GetZeroTrustCwsPolicyFindOneBy.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packagePath: pulumi.decodeOptional(
        map['packagePath'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      regoSource: pulumi.decodeOptional(map['regoSource'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
