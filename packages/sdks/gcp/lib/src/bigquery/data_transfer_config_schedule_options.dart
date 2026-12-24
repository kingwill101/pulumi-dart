// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataTransferConfigScheduleOptions({
  /// If true, automatic scheduling of data transfer runs for this
  /// configuration will be disabled. The runs can be started on ad-hoc
  /// basis using transferConfigs.startManualRuns API. When automatic
  /// scheduling is disabled, the TransferConfig.schedule field will
  /// be ignored.
  final pulumi.Input<bool?>? disableAutoScheduling,

  /// Defines time to stop scheduling transfer runs. A transfer run cannot be
  /// scheduled at or after the end time. The end time can be changed at any
  /// moment. The time when a data transfer can be triggered manually is not
  /// limited by this option.
  ///
  /// &lt;a name="nestedScheduleOptionsV2"&gt;&lt;/a&gt;The `scheduleOptionsV2` block supports:
  final pulumi.Input<String?>? endTime,

  /// Specifies time to start scheduling transfer runs. The first run will be
  /// scheduled at or after the start time according to a recurrence pattern
  /// defined in the schedule string. The start time can be changed at any
  /// moment. The time when a data transfer can be triggered manually is not
  /// limited by this option.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableAutoScheduling': ?disableAutoScheduling,
      'endTime': ?endTime,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableAutoScheduling: pulumi.decodeOptionalInput(
        map['disableAutoScheduling'],
        pulumi.decodeBool,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
