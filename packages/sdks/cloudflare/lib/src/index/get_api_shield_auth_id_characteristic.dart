// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiShieldAuthIdCharacteristic({
  /// For `type: header` or `type: cookie`: The name of the characteristic field, i.e., the header or cookie name.
  required final pulumi.Input<String> name,

  /// The type of characteristic.
  /// Available values: "header", "cookie", "jwt".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
