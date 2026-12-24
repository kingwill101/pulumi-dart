// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNodeSpecListenerOutlierDetectionBaseEjectionDuration({
  /// Unit of time.
  required final pulumi.Input<String> unit,

  /// Value for the JSON.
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
