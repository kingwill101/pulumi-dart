// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Weekly Schedule properties used to create NetApp snapshot policy
class const ElasticSnapshotPolicyWeeklyScheduleResponse({
  /// Indicates which weekday(s) snapshot(s) should be taken, accepts a list of week day names in english
  final pulumi.Input<List<String>?>? days,

  /// Indicates which hour in UTC timezone a snapshot should be taken
  final pulumi.Input<int?>? hour,

  /// Indicates which minute snapshot should be taken
  final pulumi.Input<int?>? minute,

  /// Weekly snapshot count to keep
  final pulumi.Input<int?>? snapshotsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': ?days,
      'hour': ?hour,
      'minute': ?minute,
      'snapshotsToKeep': ?snapshotsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(
        map['days'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hour: pulumi.decodeOptionalInput(map['hour'], pulumi.decodeInt),
      minute: pulumi.decodeOptionalInput(map['minute'], pulumi.decodeInt),
      snapshotsToKeep: pulumi.decodeOptionalInput(
        map['snapshotsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
