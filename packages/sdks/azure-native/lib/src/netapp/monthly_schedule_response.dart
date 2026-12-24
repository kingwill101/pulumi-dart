// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Monthly Schedule properties
class const MonthlyScheduleResponse({
  /// Indicates which days of the month snapshot should be taken. A comma delimited string.
  final pulumi.Input<String?>? daysOfMonth,

  /// Indicates which hour in UTC timezone a snapshot should be taken
  final pulumi.Input<int?>? hour,

  /// Indicates which minute snapshot should be taken
  final pulumi.Input<int?>? minute,

  /// Monthly snapshot count to keep
  final pulumi.Input<int?>? snapshotsToKeep,

  /// Resource size in bytes, current storage usage for the volume in bytes
  final pulumi.Input<double?>? usedBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfMonth': ?daysOfMonth,
      'hour': ?hour,
      'minute': ?minute,
      'snapshotsToKeep': ?snapshotsToKeep,
      'usedBytes': ?usedBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfMonth: pulumi.decodeOptionalInput(
        map['daysOfMonth'],
        pulumi.decodeString,
      ),
      hour: pulumi.decodeOptionalInput(map['hour'], pulumi.decodeInt),
      minute: pulumi.decodeOptionalInput(map['minute'], pulumi.decodeInt),
      snapshotsToKeep: pulumi.decodeOptionalInput(
        map['snapshotsToKeep'],
        pulumi.decodeInt,
      ),
      usedBytes: pulumi.decodeOptionalInput(
        map['usedBytes'],
        pulumi.decodeNumber,
      ),
    );
  }
}
