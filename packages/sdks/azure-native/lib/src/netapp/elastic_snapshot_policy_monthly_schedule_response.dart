// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Monthly Schedule properties used to create NetApp snapshot policy
class const ElasticSnapshotPolicyMonthlyScheduleResponse({
  /// Indicates which days of the month snapshot (1-31) should be taken, accepts a list of integers
  final pulumi.Input<List<int>?>? daysOfMonth,

  /// Indicates which hour in UTC timezone a snapshot should be taken
  final pulumi.Input<int?>? hour,

  /// Indicates which minute snapshot should be taken
  final pulumi.Input<int?>? minute,

  /// Monthly snapshot count to keep
  final pulumi.Input<int?>? snapshotsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfMonth': ?daysOfMonth,
      'hour': ?hour,
      'minute': ?minute,
      'snapshotsToKeep': ?snapshotsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfMonth: pulumi.decodeOptionalInput(
        map['daysOfMonth'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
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
