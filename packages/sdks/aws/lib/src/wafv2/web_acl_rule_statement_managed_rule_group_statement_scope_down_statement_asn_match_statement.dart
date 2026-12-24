// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_managed_rule_group_statement_scope_down_statement_asn_match_statement_forwarded_ip_config.dart';

class const WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementAsnMatchStatement({
  /// List of Autonomous System Numbers (ASNs) to match against. ASNs are unique identifiers assigned to large internet networks managed by organizations such as internet service providers, enterprises, universities, or government agencies.
  required final pulumi.Input<List<int>> asnLists,

  /// Configuration for inspecting IP addresses in an HTTP header instead of using the web request origin. See Forwarded IP Config below.
  final pulumi.Input<
    WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementAsnMatchStatementForwardedIpConfig?
  >?
  forwardedIpConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asnLists': asnLists,
      'forwardedIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementAsnMatchStatementForwardedIpConfig,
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
        WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementAsnMatchStatementForwardedIpConfig
            .fromMap,
      ),
    );
  }
}
