// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementIpSetReferenceStatementIpSetForwardedIpConfig({
  /// Action to take when the IP address in the header is invalid. Valid values: `MATCH`, `NO_MATCH`.
  required final pulumi.Input<String> fallbackBehavior,

  /// Name of the header containing the forwarded IP address.
  required final pulumi.Input<String> headerName,

  /// Position in the header to use. Valid values: `FIRST`, `LAST`, `ANY`.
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
