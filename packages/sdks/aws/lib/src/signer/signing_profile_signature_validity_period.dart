// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SigningProfileSignatureValidityPeriod({
  /// The time unit for signature validity. Valid values: `DAYS`, `MONTHS`, `YEARS`.
  required final pulumi.Input<String> type,

  /// The numerical value of the time unit for signature validity.
  required final pulumi.Input<int> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeInt),
    );
  }
}
