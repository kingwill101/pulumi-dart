// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ShareableCapacityStatus reports aggregate amounts for a single shareable capacity key.
class const ShareableCapacityStatusPatch({
  /// Available is Total minus Consumed, never negative.
  final pulumi.Input<String?>? available,

  /// Consumed is the amount drawn by current allocations.
  final pulumi.Input<String?>? consumed,

  /// Name is the capacity name.
  final pulumi.Input<String?>? name,

  /// Total is the sum of this capacity across shareable devices in the pool.
  final pulumi.Input<String?>? total,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': ?available,
      'consumed': ?consumed,
      'name': ?name,
      'total': ?total,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeOptionalInput(
        map['available'],
        pulumi.decodeString,
      ),
      consumed: pulumi.decodeOptionalInput(
        map['consumed'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      total: pulumi.decodeOptionalInput(map['total'], pulumi.decodeString),
    );
  }
}
