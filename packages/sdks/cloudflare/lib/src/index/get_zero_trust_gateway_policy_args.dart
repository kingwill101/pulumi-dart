// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_policy_filter.dart';

/// {@template pulumi_index_get_zero_trust_gateway_policy_get_zero_trust_gateway_policy_args_doc}
/// Arguments for getZeroTrustGatewayPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_gateway_policy_get_zero_trust_gateway_policy_args_doc}
class const GetZeroTrustGatewayPolicyArgs({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustGatewayPolicyFilter?>? filter,

  /// Identify the API resource with a UUID.
  final pulumi.Input<String?>? ruleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustGatewayPolicyFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'ruleId': ?ruleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustGatewayPolicyFilter.fromMap,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
    );
  }
}
