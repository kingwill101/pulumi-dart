// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AcceleratorTotalMemoryMiBRequest
class const AcceleratorTotalMemoryMiBRequestResponse({
  /// The memory maximum in MiB.
  final pulumi.Input<int?>? max,

  /// The memory minimum in MiB.
  final pulumi.Input<int?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
    );
  }
}
