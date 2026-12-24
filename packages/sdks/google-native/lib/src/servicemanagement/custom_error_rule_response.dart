// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A custom error rule.
class const CustomErrorRuleResponse({
  /// Mark this message as possible payload in error response. Otherwise, objects of this type will be filtered when they appear in error payload.
  required final pulumi.Input<bool> isErrorType,

  /// Selects messages to which this rule applies. Refer to selector for syntax details.
  required final pulumi.Input<String> selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isErrorType': isErrorType, 'selector': selector};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isErrorType: pulumi.decodeInput(map['isErrorType'], pulumi.decodeBool),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
    );
  }
}
