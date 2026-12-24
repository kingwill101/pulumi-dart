// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatementIpSetForwardedIpConfig({
  /// The match status to assign to the web request if the request doesn't have a valid IP address in the specified position. Valid values include: `MATCH` or `NO_MATCH`.
  required final pulumi.Input<String> fallbackBehavior,

  /// The name of the HTTP header to use for the IP address.
  required final pulumi.Input<String> headerName,

  /// The position in the header to search for the IP address. Valid values include: `FIRST`, `LAST`, or `ANY`. If `ANY` is specified and the header contains more than 10 IP addresses, AWS WAFv2 inspects the last 10.
  required final pulumi.Input<String> position,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fallbackBehavior': fallbackBehavior,
      'headerName': headerName,
      'position': position,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallbackBehavior: pulumi.decodeInput(
        map['fallbackBehavior'],
        pulumi.decodeString,
      ),
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      position: pulumi.decodeInput(map['position'], pulumi.decodeString),
    );
  }
}
