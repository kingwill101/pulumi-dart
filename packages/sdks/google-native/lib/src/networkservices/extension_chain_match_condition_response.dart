// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Conditions under which this chain is invoked for a request.
class const ExtensionChainMatchConditionResponse({
  /// A Common Expression Language (CEL) expression that is used to match requests for which the extension chain is executed.
  required final pulumi.Input<String> celExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'celExpression': celExpression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      celExpression: pulumi.decodeInput(
        map['celExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
