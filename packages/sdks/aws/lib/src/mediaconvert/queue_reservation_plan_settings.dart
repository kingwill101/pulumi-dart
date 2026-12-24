// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueueReservationPlanSettings({
  /// Length of the term of your reserved queue pricing plan commitment. Valid value is `ONE_YEAR`.
  required final pulumi.Input<String> commitment,

  /// Renewal type of your reserved queue pricing plan. Valid values are `AUTO_RENEW` or `EXPIRE`.
  required final pulumi.Input<String> renewalType,

  /// Number of reserved transcode slots (RTS) for queue.
  required final pulumi.Input<int> reservedSlots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitment': commitment,
      'renewalType': renewalType,
      'reservedSlots': reservedSlots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitment: pulumi.decodeInput(map['commitment'], pulumi.decodeString),
      renewalType: pulumi.decodeInput(map['renewalType'], pulumi.decodeString),
      reservedSlots: pulumi.decodeInput(map['reservedSlots'], pulumi.decodeInt),
    );
  }
}
