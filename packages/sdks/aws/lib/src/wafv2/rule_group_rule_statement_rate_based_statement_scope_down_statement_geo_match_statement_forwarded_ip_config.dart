// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatementForwardedIpConfig({
  /// The match status to assign to the web request if the request doesn't have a valid IP address in the specified position. Valid values include: `MATCH` or `NO_MATCH`.
  required final pulumi.Input<String> fallbackBehavior,

  /// The name of the HTTP header to use for the IP address.
  required final pulumi.Input<String> headerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fallbackBehavior': fallbackBehavior,
      'headerName': headerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallbackBehavior: pulumi.decodeInput(
        map['fallbackBehavior'],
        pulumi.decodeString,
      ),
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
    );
  }
}
