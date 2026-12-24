// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ShareableCapacityStatus reports aggregate amounts for a single shareable capacity key.
class const ShareableCapacityStatus({
  /// Available is Total minus Consumed, never negative.
  required final pulumi.Input<String> available,

  /// Consumed is the amount drawn by current allocations.
  required final pulumi.Input<String> consumed,

  /// Name is the capacity name.
  required final pulumi.Input<String> name,

  /// Total is the sum of this capacity across shareable devices in the pool.
  required final pulumi.Input<String> total,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': available,
      'consumed': consumed,
      'name': name,
      'total': total,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeInput(map['available'], pulumi.decodeString),
      consumed: pulumi.decodeInput(map['consumed'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      total: pulumi.decodeInput(map['total'], pulumi.decodeString),
    );
  }
}
