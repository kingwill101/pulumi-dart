import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of IPAddressTypeEnumValue
class const IPAddressTypeEnumValue({
  /// Property value
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
