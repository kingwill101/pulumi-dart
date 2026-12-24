// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobStatistics2ReservationUsageItemResponse({
  /// [Output only] Reservation name or "unreserved" for on-demand resources usage.
  required final pulumi.Input<String> name,

  /// [Output only] Slot-milliseconds the job spent in the given reservation.
  required final pulumi.Input<String> slotMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'slotMs': slotMs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      slotMs: pulumi.decodeInput(map['slotMs'], pulumi.decodeString),
    );
  }
}
