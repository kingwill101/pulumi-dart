// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Weekly Schedule properties, make a snapshot every week at a specific day or days
class const WeeklyScheduleResponse({
  /// Indicates which weekdays snapshot should be taken, accepts a comma separated list of week day names in english
  final pulumi.Input<String?>? day,

  /// Indicates which hour in UTC timezone a snapshot should be taken
  final pulumi.Input<int?>? hour,

  /// Indicates which minute snapshot should be taken
  final pulumi.Input<int?>? minute,

  /// Weekly snapshot count to keep
  final pulumi.Input<int?>? snapshotsToKeep,

  /// Resource size in bytes, current storage usage for the volume in bytes
  final pulumi.Input<double?>? usedBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': ?day,
      'hour': ?hour,
      'minute': ?minute,
      'snapshotsToKeep': ?snapshotsToKeep,
      'usedBytes': ?usedBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeOptionalInput(map['day'], pulumi.decodeString),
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
