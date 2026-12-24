// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the limit name.
class const LimitNameResponse({
  /// The localized limit name.
  required final pulumi.Input<String> localizedValue,

  /// The limit name.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'localizedValue': localizedValue, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localizedValue: pulumi.decodeInput(
        map['localizedValue'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
