// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReceivedLicenseEntitlement({
  /// Indicates whether check-ins are allowed.
  required final pulumi.Input<bool> allowCheckIn,

  /// Maximum entitlement count. Use if the unit is not None.
  required final pulumi.Input<int> maxCount,

  /// The key name.
  required final pulumi.Input<String> name,

  /// Indicates whether overages are allowed.
  required final pulumi.Input<bool> overage,

  /// Entitlement unit.
  required final pulumi.Input<String> unit,

  /// The value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCheckIn': allowCheckIn,
      'maxCount': maxCount,
      'name': name,
      'overage': overage,
      'unit': unit,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCheckIn: pulumi.decodeInput(map['allowCheckIn'], pulumi.decodeBool),
      maxCount: pulumi.decodeInput(map['maxCount'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      overage: pulumi.decodeInput(map['overage'], pulumi.decodeBool),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
