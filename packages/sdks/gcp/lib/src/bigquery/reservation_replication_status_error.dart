// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservationReplicationStatusError({
  /// (Output)
  /// The status code, which should be an enum value of [google.rpc.Code](https://cloud.google.com/bigquery/docs/reference/reservations/rpc/google.rpc#google.rpc.Code).
  final pulumi.Input<int?>? code,

  /// (Output)
  /// A developer-facing error message, which should be in English.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code, 'message': ?message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeInt),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
