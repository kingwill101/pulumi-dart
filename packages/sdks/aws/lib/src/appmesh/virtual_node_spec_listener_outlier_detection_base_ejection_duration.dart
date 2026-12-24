// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNodeSpecListenerOutlierDetectionBaseEjectionDuration({
  /// Unit of time. Valid values: `ms`, `s`.
  required final pulumi.Input<String> unit,

  /// Value for the JSON. Must be between 1 and 100 characters in length.
  required final pulumi.Input<int> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'unit': unit, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeInt),
    );
  }
}
