// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom Keys credential object
class const CustomKeys({final pulumi.Input<Map<String, String>?>? keys}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keys': ?keys};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
