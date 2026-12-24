// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the input for dtmf event.
class const GoogleCloudDialogflowCxV3beta1DtmfInputResponse({
  /// The dtmf digits.
  required final pulumi.Input<String> digits,

  /// The finish digit (if any).
  required final pulumi.Input<String> finishDigit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'digits': digits, 'finishDigit': finishDigit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digits: pulumi.decodeInput(map['digits'], pulumi.decodeString),
      finishDigit: pulumi.decodeInput(map['finishDigit'], pulumi.decodeString),
    );
  }
}
