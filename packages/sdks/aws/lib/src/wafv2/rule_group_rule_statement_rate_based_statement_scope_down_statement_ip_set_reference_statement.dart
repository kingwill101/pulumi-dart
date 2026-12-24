// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_ip_set_reference_statement_ip_set_forwarded_ip_config.dart';

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatement({
  /// ARN of the IP Set that this statement references.
  required final pulumi.Input<String> arn,

  /// Configuration for inspecting IP addresses in an HTTP header that you specify, instead of using the IP address that's reported by the web request origin. See IPSet Forwarded IP Config below for more details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatementIpSetForwardedIpConfig?
  >?
  ipSetForwardedIpConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'ipSetForwardedIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatementIpSetForwardedIpConfig,
            Map<String, dynamic>
          >(ipSetForwardedIpConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      ipSetForwardedIpConfig: pulumi.decodeOptionalObjectInput(
        map['ipSetForwardedIpConfig'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatementIpSetForwardedIpConfig
            .fromMap,
      ),
    );
  }
}
