// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_cws_policies_get_zero_trust_cws_policies_args_doc}
/// Arguments for getZeroTrustCwsPolicies.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_policies_get_zero_trust_cws_policies_args_doc}
class const GetZeroTrustCwsPoliciesArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter by policy name (case-insensitive substring match)
  final pulumi.Input<String?>? name,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  final pulumi.Input<String?>? order,

  /// Filter by package path (case-sensitive literal substring match)
  final pulumi.Input<String?>? packagePath,

  /// Filter to policies attached to (members of) this policy set
  final pulumi.Input<String?>? policySetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'name': ?name,
      'order': ?order,
      'packagePath': ?packagePath,
      'policySetId': ?policySetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      packagePath: pulumi.decodeOptionalInput(
        map['packagePath'],
        pulumi.decodeString,
      ),
      policySetId: pulumi.decodeOptionalInput(
        map['policySetId'],
        pulumi.decodeString,
      ),
    );
  }
}
