// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Extra Parameter in a Connection Setting Properties to indicate service provider specific properties
class const ConnectionSettingParameterResponse({
  /// Key for the Connection Setting Parameter.
  final pulumi.Input<String?>? key,

  /// Value associated with the Connection Setting Parameter.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
