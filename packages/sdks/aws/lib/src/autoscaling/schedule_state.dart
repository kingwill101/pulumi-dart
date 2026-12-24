// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Schedule resources.
class const ScheduleState({
  /// ARN assigned by AWS to the Auto Scaling schedule.
  final pulumi.Input<String?>? arn,

  /// The name of the Auto Scaling group.
  final pulumi.Input<String?>? autoscalingGroupName,

  /// The initial capacity of the Auto Scaling group after the scheduled action runs and the capacity it attempts to maintain. Set to `-1` if you don't want to change the desired capacity at the scheduled time. Defaults to `0`.
  final pulumi.Input<int?>? desiredCapacity,

  /// The date and time for the recurring schedule to end, in UTC with the format `"YYYY-MM-DDThh:mm:ssZ"` (e.g. `"2021-06-01T00:00:00Z"`).
  final pulumi.Input<String?>? endTime,

  /// The maximum size of the Auto Scaling group. Set to `-1` if you don't want to change the maximum size at the scheduled time. Defaults to `0`.
  final pulumi.Input<int?>? maxSize,

  /// The minimum size of the Auto Scaling group. Set to `-1` if you don't want to change the minimum size at the scheduled time. Defaults to `0`.
  final pulumi.Input<int?>? minSize,

  /// The recurring schedule for this action specified using the Unix cron syntax format.
  final pulumi.Input<String?>? recurrence,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of this scaling action.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? scheduledActionName,

  /// The date and time for the recurring schedule to start, in UTC with the format `"YYYY-MM-DDThh:mm:ssZ"` (e.g. `"2021-06-01T00:00:00Z"`).
  final pulumi.Input<String?>? startTime,

  /// Specifies the time zone for a cron expression. Valid values are the canonical names of the IANA time zones (such as `Etc/GMT+9` or `Pacific/Tahiti`).
  ///
  /// &gt; **NOTE:** When `startTime` and `endTime` are specified with `recurrence` , they form the boundaries of when the recurring action will start and stop.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoscalingGroupName': ?autoscalingGroupName,
      'desiredCapacity': ?desiredCapacity,
      'endTime': ?endTime,
      'maxSize': ?maxSize,
      'minSize': ?minSize,
      'recurrence': ?recurrence,
      'region': ?region,
      'scheduledActionName': ?scheduledActionName,
      'startTime': ?startTime,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoscalingGroupName: pulumi.decodeOptionalInput(
        map['autoscalingGroupName'],
        pulumi.decodeString,
      ),
      desiredCapacity: pulumi.decodeOptionalInput(
        map['desiredCapacity'],
        pulumi.decodeInt,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      maxSize: pulumi.decodeOptionalInput(map['maxSize'], pulumi.decodeInt),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeInt),
      recurrence: pulumi.decodeOptionalInput(
        map['recurrence'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduledActionName: pulumi.decodeOptionalInput(
        map['scheduledActionName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
