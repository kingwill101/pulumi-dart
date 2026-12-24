// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_asn_match_statement_forwarded_ip_config.dart';

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatement({
  /// List of Autonomous System Numbers (ASNs).
  required final pulumi.Input<List<int>> asnLists,

  /// Configuration for inspecting IP addresses in an HTTP header that you specify, instead of using the IP address that's reported by the web request origin. See Forwarded IP Config below for more details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatementForwardedIpConfig?
  >?
  forwardedIpConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asnLists': asnLists,
      'forwardedIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatementForwardedIpConfig,
            Map<String, dynamic>
          >(forwardedIpConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asnLists: pulumi.decodeInput(
        map['asnLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      forwardedIpConfig: pulumi.decodeOptionalObjectInput(
        map['forwardedIpConfig'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatementForwardedIpConfig
            .fromMap,
      ),
    );
  }
}
