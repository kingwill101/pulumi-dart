// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterTrialMetadata({
  /// End time of the trial cluster.
  final pulumi.Input<String?>? endTime,

  /// Grace end time of the trial cluster.
  final pulumi.Input<String?>? graceEndTime,

  /// Start time of the trial cluster.
  final pulumi.Input<String?>? startTime,

  /// Upgrade time of the trial cluster to standard cluster.
  final pulumi.Input<String?>? upgradeTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'graceEndTime': ?graceEndTime,
      'startTime': ?startTime,
      'upgradeTime': ?upgradeTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      graceEndTime: pulumi.decodeOptionalInput(
        map['graceEndTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      upgradeTime: pulumi.decodeOptionalInput(
        map['upgradeTime'],
        pulumi.decodeString,
      ),
    );
  }
}
