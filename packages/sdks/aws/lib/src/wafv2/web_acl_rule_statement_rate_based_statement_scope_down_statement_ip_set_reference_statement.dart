// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_ip_set_reference_statement_ip_set_forwarded_ip_config.dart';

class const WebAclRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatement({
  /// ARN of the IP set to reference.
  required final pulumi.Input<String> arn,

  /// Configuration for inspecting forwarded IP headers. See IP Set Forwarded IP Config below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatementIpSetForwardedIpConfig?
  >?
  ipSetForwardedIpConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'ipSetForwardedIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatementIpSetForwardedIpConfig,
            Map<String, dynamic>
          >(ipSetForwardedIpConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      ipSetForwardedIpConfig: pulumi.decodeOptionalObjectInput(
        map['ipSetForwardedIpConfig'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatementIpSetForwardedIpConfig
            .fromMap,
      ),
    );
  }
}
