// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SkuCostResponse({
  /// The extended unit.
  final pulumi.Input<String?>? extendedUnit,

  /// The meter id.
  required final pulumi.Input<String> meterId,

  /// The quantity.
  final pulumi.Input<int?>? quantity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedUnit': ?extendedUnit,
      'meterId': meterId,
      'quantity': ?quantity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedUnit: pulumi.decodeOptionalInput(
        map['extendedUnit'],
        pulumi.decodeString,
      ),
      meterId: pulumi.decodeInput(map['meterId'], pulumi.decodeString),
      quantity: pulumi.decodeOptionalInput(map['quantity'], pulumi.decodeInt),
    );
  }
}
