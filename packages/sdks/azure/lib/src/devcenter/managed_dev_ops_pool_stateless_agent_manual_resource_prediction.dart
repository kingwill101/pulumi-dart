// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_dev_ops_pool_stateless_agent_manual_resource_prediction_friday_schedule.dart';
import 'managed_dev_ops_pool_stateless_agent_manual_resource_prediction_monday_schedule.dart';
import 'managed_dev_ops_pool_stateless_agent_manual_resource_prediction_saturday_schedule.dart';
import 'managed_dev_ops_pool_stateless_agent_manual_resource_prediction_sunday_schedule.dart';
import 'managed_dev_ops_pool_stateless_agent_manual_resource_prediction_thursday_schedule.dart';
import 'managed_dev_ops_pool_stateless_agent_manual_resource_prediction_tuesday_schedule.dart';
import 'managed_dev_ops_pool_stateless_agent_manual_resource_prediction_wednesday_schedule.dart';

class const ManagedDevOpsPoolStatelessAgentManualResourcePrediction({
  /// A number of agents available 24/7 all week. Possible values range between `1` and `maximumConcurrency`.
  final pulumi.Input<int?>? allWeekSchedule,

  /// One or more `dailySchedule` blocks as defined below.
  final pulumi.Input<
    List<ManagedDevOpsPoolStatelessAgentManualResourcePredictionFridaySchedule>?
  >?
  fridaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  final pulumi.Input<
    List<ManagedDevOpsPoolStatelessAgentManualResourcePredictionMondaySchedule>?
  >?
  mondaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  final pulumi.Input<
    List<
      ManagedDevOpsPoolStatelessAgentManualResourcePredictionSaturdaySchedule
    >?
  >?
  saturdaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  final pulumi.Input<
    List<ManagedDevOpsPoolStatelessAgentManualResourcePredictionSundaySchedule>?
  >?
  sundaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  final pulumi.Input<
    List<
      ManagedDevOpsPoolStatelessAgentManualResourcePredictionThursdaySchedule
    >?
  >?
  thursdaySchedules,

  /// Specifies the time zone for the predictions data to be provisioned at. Defaults to `UTC`.
  ///
  /// &gt; **Note:** A list of possible values for `timeZoneName` are available by executing `[System.TimeZoneInfo]::GetSystemTimeZones()` in PowerShell.
  final pulumi.Input<String?>? timeZoneName,

  /// One or more `dailySchedule` blocks as defined below.
  final pulumi.Input<
    List<
      ManagedDevOpsPoolStatelessAgentManualResourcePredictionTuesdaySchedule
    >?
  >?
  tuesdaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  ///
  /// &gt; **Note:** Exactly one of `allWeekSchedule` or at least one individual daily schedule block must be specified.
  ///
  /// &gt; **Note:** Please refer to [Microsoft documentation](https://learn.microsoft.com/azure/devops/managed-devops-pools/configure-scaling?view=azure-devops&tabs=azure-cli#manual) for more information about the manual predictions setup.
  final pulumi.Input<
    List<
      ManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule
    >?
  >?
  wednesdaySchedules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allWeekSchedule': ?allWeekSchedule,
      'fridaySchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ManagedDevOpsPoolStatelessAgentManualResourcePredictionFridaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            fridaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedDevOpsPoolStatelessAgentManualResourcePredictionFridaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mondaySchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ManagedDevOpsPoolStatelessAgentManualResourcePredictionMondaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            mondaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedDevOpsPoolStatelessAgentManualResourcePredictionMondaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'saturdaySchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ManagedDevOpsPoolStatelessAgentManualResourcePredictionSaturdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            saturdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedDevOpsPoolStatelessAgentManualResourcePredictionSaturdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sundaySchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ManagedDevOpsPoolStatelessAgentManualResourcePredictionSundaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            sundaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedDevOpsPoolStatelessAgentManualResourcePredictionSundaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'thursdaySchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ManagedDevOpsPoolStatelessAgentManualResourcePredictionThursdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            thursdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedDevOpsPoolStatelessAgentManualResourcePredictionThursdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeZoneName': ?timeZoneName,
      'tuesdaySchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ManagedDevOpsPoolStatelessAgentManualResourcePredictionTuesdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            tuesdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedDevOpsPoolStatelessAgentManualResourcePredictionTuesdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wednesdaySchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            wednesdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allWeekSchedule: pulumi.decodeOptionalInput(
        map['allWeekSchedule'],
        pulumi.decodeInt,
      ),
      fridaySchedules: pulumi.decodeOptionalInput(
        map['fridaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedDevOpsPoolStatelessAgentManualResourcePredictionFridaySchedule
              .fromMap,
        ),
      ),
      mondaySchedules: pulumi.decodeOptionalInput(
        map['mondaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedDevOpsPoolStatelessAgentManualResourcePredictionMondaySchedule
              .fromMap,
        ),
      ),
      saturdaySchedules: pulumi.decodeOptionalInput(
        map['saturdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedDevOpsPoolStatelessAgentManualResourcePredictionSaturdaySchedule
              .fromMap,
        ),
      ),
      sundaySchedules: pulumi.decodeOptionalInput(
        map['sundaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedDevOpsPoolStatelessAgentManualResourcePredictionSundaySchedule
              .fromMap,
        ),
      ),
      thursdaySchedules: pulumi.decodeOptionalInput(
        map['thursdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedDevOpsPoolStatelessAgentManualResourcePredictionThursdaySchedule
              .fromMap,
        ),
      ),
      timeZoneName: pulumi.decodeOptionalInput(
        map['timeZoneName'],
        pulumi.decodeString,
      ),
      tuesdaySchedules: pulumi.decodeOptionalInput(
        map['tuesdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedDevOpsPoolStatelessAgentManualResourcePredictionTuesdaySchedule
              .fromMap,
        ),
      ),
      wednesdaySchedules: pulumi.decodeOptionalInput(
        map['wednesdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule
              .fromMap,
        ),
      ),
    );
  }
}
