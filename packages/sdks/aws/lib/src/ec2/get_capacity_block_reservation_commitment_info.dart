// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCapacityBlockReservationCommitmentInfo({
  /// Date and time the commitment duration ends in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  required final pulumi.Input<String> commitmentEndDate,

  /// Number of instances committed to the Capacity Block reservation.
  required final pulumi.Input<int> committedInstanceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitmentEndDate': commitmentEndDate,
      'committedInstanceCount': committedInstanceCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitmentEndDate: pulumi.decodeInput(
        map['commitmentEndDate'],
        pulumi.decodeString,
      ),
      committedInstanceCount: pulumi.decodeInput(
        map['committedInstanceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
