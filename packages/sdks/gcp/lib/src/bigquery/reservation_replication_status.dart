// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reservation_replication_status_error.dart';

class const ReservationReplicationStatus({
  /// (Output)
  /// The last error encountered while trying to replicate changes from the primary to the
  /// secondary. This field is only available if the replication has not succeeded since.
  /// Structure is documented below.
  final pulumi.Input<List<ReservationReplicationStatusError>?>? errors,

  /// (Output)
  /// The time at which the last error was encountered while trying to replicate changes from
  /// the primary to the secondary. This field is only available if the replication has not
  /// succeeded since.
  final pulumi.Input<String?>? lastErrorTime,

  /// (Output)
  /// A timestamp corresponding to the last change on the primary that was successfully
  /// replicated to the secondary.
  final pulumi.Input<String?>? lastReplicationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReservationReplicationStatusError>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ReservationReplicationStatusError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastErrorTime': ?lastErrorTime,
      'lastReplicationTime': ?lastReplicationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          ReservationReplicationStatusError.fromMap,
        ),
      ),
      lastErrorTime: pulumi.decodeOptionalInput(
        map['lastErrorTime'],
        pulumi.decodeString,
      ),
      lastReplicationTime: pulumi.decodeOptionalInput(
        map['lastReplicationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
