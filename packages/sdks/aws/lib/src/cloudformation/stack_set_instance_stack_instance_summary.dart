// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StackSetInstanceStackInstanceSummary({
  /// Target AWS Account ID to create a Stack based on the StackSet. Defaults to current account.
  final pulumi.Input<String?>? accountId,

  /// Organizational unit ID in which the stack is deployed.
  final pulumi.Input<String?>? organizationalUnitId,

  /// Stack identifier.
  final pulumi.Input<String?>? stackId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'organizationalUnitId': ?organizationalUnitId,
      'stackId': ?stackId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      organizationalUnitId: pulumi.decodeOptionalInput(
        map['organizationalUnitId'],
        pulumi.decodeString,
      ),
      stackId: pulumi.decodeOptionalInput(map['stackId'], pulumi.decodeString),
    );
  }
}
