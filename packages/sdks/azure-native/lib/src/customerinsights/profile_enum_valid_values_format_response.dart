// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Valid enum values in case of an enum property.
class const ProfileEnumValidValuesFormatResponse({
  /// Localized names of the enum member.
  final pulumi.Input<Map<String, String>?>? localizedValueNames,

  /// The integer value of the enum member.
  final pulumi.Input<int?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localizedValueNames': ?localizedValueNames,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localizedValueNames: pulumi.decodeOptionalInput(
        map['localizedValueNames'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeInt),
    );
  }
}
