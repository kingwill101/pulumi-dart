// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_policy_set_filter.dart';

/// {@template pulumi_index_get_zero_trust_cws_policy_set_get_zero_trust_cws_policy_set_args_doc}
/// Arguments for getZeroTrustCwsPolicySet.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_policy_set_get_zero_trust_cws_policy_set_args_doc}
class const GetZeroTrustCwsPolicySetArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustCwsPolicySetFilter?>? filter,

  /// ID of the policy set to retrieve
  final pulumi.Input<String?>? policySetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsPolicySetFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'policySetId': ?policySetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCwsPolicySetFilter.fromMap,
      ),
      policySetId: pulumi.decodeOptionalInput(
        map['policySetId'],
        pulumi.decodeString,
      ),
    );
  }
}
