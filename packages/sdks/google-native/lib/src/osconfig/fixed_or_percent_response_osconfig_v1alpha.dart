// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message encapsulating a value that can be either absolute ("fixed") or relative ("percent") to a value.
class const FixedOrPercentResponseOsconfigV1alpha({
  /// Specifies a fixed value.
  required final pulumi.Input<int> fixed,

  /// Specifies the relative value defined as a percentage, which will be multiplied by a reference value.
  required final pulumi.Input<int> percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fixed': fixed, 'percent': percent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixed: pulumi.decodeInput(map['fixed'], pulumi.decodeInt),
      percent: pulumi.decodeInput(map['percent'], pulumi.decodeInt),
    );
  }
}
