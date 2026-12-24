// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'refresh_schedule_schedule.dart';

/// {@template pulumi_quicksight_refresh_schedule_refresh_schedule_args_doc}
/// The set of arguments for RefreshSchedule.
/// {@endtemplate}
/// {@macro pulumi_quicksight_refresh_schedule_refresh_schedule_args_doc}
class const RefreshScheduleArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// ID of the dataset.
  required final pulumi.Input<String> dataSetId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// [Refresh schedule](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_RefreshSchedule.html) configuration. See `schedule` Block.
  required final pulumi.Input<RefreshScheduleSchedule> schedule,

  /// ID of the refresh schedule.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> scheduleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'dataSetId': dataSetId,
      'region': ?region,
      'schedule':
          pulumi.Input.mapInputValue<
            RefreshScheduleSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'scheduleId': scheduleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      dataSetId: pulumi.decodeInput(map['dataSetId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        RefreshScheduleSchedule.fromMap,
      ),
      scheduleId: pulumi.decodeInput(map['scheduleId'], pulumi.decodeString),
    );
  }
}
