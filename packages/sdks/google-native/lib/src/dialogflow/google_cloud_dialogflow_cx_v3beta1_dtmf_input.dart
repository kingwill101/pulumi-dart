// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the input for dtmf event.
class const GoogleCloudDialogflowCxV3beta1DtmfInput({
  /// The dtmf digits.
  final pulumi.Input<String?>? digits,

  /// The finish digit (if any).
  final pulumi.Input<String?>? finishDigit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'digits': ?digits, 'finishDigit': ?finishDigit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digits: pulumi.decodeOptionalInput(map['digits'], pulumi.decodeString),
      finishDigit: pulumi.decodeOptionalInput(
        map['finishDigit'],
        pulumi.decodeString,
      ),
    );
  }
}
