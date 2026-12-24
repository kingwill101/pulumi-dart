// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodeSwapStatus represents swap memory information.
class const NodeSwapStatusPatch({
  /// Total amount of swap memory in bytes.
  final pulumi.Input<int?>? capacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
    );
  }
}
