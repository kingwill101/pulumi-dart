// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_geo_match_statement_forwarded_ip_config.dart';

class const WebAclRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatement({
  /// List of two-character country codes (ISO 3166-1 alpha-2).
  required final pulumi.Input<List<String>> countryCodes,

  /// Configuration for inspecting forwarded IP headers. See Forwarded IP Config below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatementForwardedIpConfig?
  >?
  forwardedIpConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countryCodes': countryCodes,
      'forwardedIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatementForwardedIpConfig,
            Map<String, dynamic>
          >(forwardedIpConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countryCodes: pulumi.decodeInput(
        map['countryCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      forwardedIpConfig: pulumi.decodeOptionalObjectInput(
        map['forwardedIpConfig'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatementForwardedIpConfig
            .fromMap,
      ),
    );
  }
}
