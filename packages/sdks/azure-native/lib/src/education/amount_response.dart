// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The amount.
class const AmountResponse({
  /// The type of currency being used for the value.
  final pulumi.Input<String?>? currency,

  /// Amount value.
  final pulumi.Input<double?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'currency': ?currency, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeNumber),
    );
  }
}
