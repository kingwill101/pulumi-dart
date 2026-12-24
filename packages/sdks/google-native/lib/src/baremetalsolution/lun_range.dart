// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A LUN(Logical Unit Number) range.
class const LunRange({
  /// Number of LUNs to create.
  final pulumi.Input<int?>? quantity,

  /// The requested size of each LUN, in GB.
  final pulumi.Input<int?>? sizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'quantity': ?quantity, 'sizeGb': ?sizeGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quantity: pulumi.decodeOptionalInput(map['quantity'], pulumi.decodeInt),
      sizeGb: pulumi.decodeOptionalInput(map['sizeGb'], pulumi.decodeInt),
    );
  }
}
