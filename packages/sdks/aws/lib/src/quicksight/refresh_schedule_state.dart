// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'refresh_schedule_schedule.dart';

/// Input properties used for looking up and filtering RefreshSchedule resources.
class const RefreshScheduleState({
  /// ARN of the refresh schedule.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// ID of the dataset.
  final pulumi.Input<String?>? dataSetId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// [Refresh schedule](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_RefreshSchedule.html) configuration. See `schedule` Block.
  final pulumi.Input<RefreshScheduleSchedule?>? schedule,

  /// ID of the refresh schedule.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? scheduleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'dataSetId': ?dataSetId,
      'region': ?region,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            RefreshScheduleSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'scheduleId': ?scheduleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      dataSetId: pulumi.decodeOptionalInput(
        map['dataSetId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        RefreshScheduleSchedule.fromMap,
      ),
      scheduleId: pulumi.decodeOptionalInput(
        map['scheduleId'],
        pulumi.decodeString,
      ),
    );
  }
}
