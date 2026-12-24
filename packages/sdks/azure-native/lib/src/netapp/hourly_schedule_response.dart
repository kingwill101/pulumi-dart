// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hourly Schedule properties
class const HourlyScheduleResponse({
  /// Indicates which minute snapshot should be taken
  final pulumi.Input<int?>? minute,

  /// Hourly snapshot count to keep
  final pulumi.Input<int?>? snapshotsToKeep,

  /// Resource size in bytes, current storage usage for the volume in bytes
  final pulumi.Input<double?>? usedBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minute': ?minute,
      'snapshotsToKeep': ?snapshotsToKeep,
      'usedBytes': ?usedBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
