// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Daily Schedule properties
class const DailyScheduleResponse({
  /// Indicates which hour in UTC timezone a snapshot should be taken
  final pulumi.Input<int?>? hour,

  /// Indicates which minute snapshot should be taken
  final pulumi.Input<int?>? minute,

  /// Daily snapshot count to keep
  final pulumi.Input<int?>? snapshotsToKeep,

  /// Resource size in bytes, current storage usage for the volume in bytes
  final pulumi.Input<double?>? usedBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hour': ?hour,
      'minute': ?minute,
      'snapshotsToKeep': ?snapshotsToKeep,
      'usedBytes': ?usedBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
