// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_policy_find_one_by.dart';

/// {@template pulumi_index_get_zero_trust_cws_policy_get_zero_trust_cws_policy_args_doc}
/// Arguments for getZeroTrustCwsPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_policy_get_zero_trust_cws_policy_args_doc}
class const GetZeroTrustCwsPolicyArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustCwsPolicyFindOneBy?>? findOneBy,

  /// ID of the policy to retrieve
  final pulumi.Input<String?>? policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'findOneBy':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsPolicyFindOneBy,
            Map<String, dynamic>
          >(findOneBy, (value) => value.toMap()),
      'policyId': ?policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      findOneBy: pulumi.decodeOptionalObjectInput(
        map['findOneBy'],
        GetZeroTrustCwsPolicyFindOneBy.fromMap,
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
    );
  }
}
