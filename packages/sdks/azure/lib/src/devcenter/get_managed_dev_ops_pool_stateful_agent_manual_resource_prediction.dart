// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_dev_ops_pool_stateful_agent_manual_resource_prediction_friday_schedule.dart';
import 'get_managed_dev_ops_pool_stateful_agent_manual_resource_prediction_monday_schedule.dart';
import 'get_managed_dev_ops_pool_stateful_agent_manual_resource_prediction_saturday_schedule.dart';
import 'get_managed_dev_ops_pool_stateful_agent_manual_resource_prediction_sunday_schedule.dart';
import 'get_managed_dev_ops_pool_stateful_agent_manual_resource_prediction_thursday_schedule.dart';
import 'get_managed_dev_ops_pool_stateful_agent_manual_resource_prediction_tuesday_schedule.dart';
import 'get_managed_dev_ops_pool_stateful_agent_manual_resource_prediction_wednesday_schedule.dart';

class const GetManagedDevOpsPoolStatefulAgentManualResourcePrediction({
  /// A number of agents available 24/7 all week.
  required final pulumi.Input<int> allWeekSchedule,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatefulAgentManualResourcePredictionFridaySchedule
    >
  >
  fridaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatefulAgentManualResourcePredictionMondaySchedule
    >
  >
  mondaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatefulAgentManualResourcePredictionSaturdaySchedule
    >
  >
  saturdaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatefulAgentManualResourcePredictionSundaySchedule
    >
  >
  sundaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatefulAgentManualResourcePredictionThursdaySchedule
    >
  >
  thursdaySchedules,

  /// The time zone for the predictions data to be provisioned at.
  required final pulumi.Input<String> timeZoneName,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatefulAgentManualResourcePredictionTuesdaySchedule
    >
  >
  tuesdaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatefulAgentManualResourcePredictionWednesdaySchedule
    >
  >
  wednesdaySchedules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allWeekSchedule': allWeekSchedule,
      'fridaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatefulAgentManualResourcePredictionFridaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            fridaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatefulAgentManualResourcePredictionFridaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mondaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatefulAgentManualResourcePredictionMondaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            mondaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatefulAgentManualResourcePredictionMondaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'saturdaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatefulAgentManualResourcePredictionSaturdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            saturdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatefulAgentManualResourcePredictionSaturdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sundaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatefulAgentManualResourcePredictionSundaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            sundaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatefulAgentManualResourcePredictionSundaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'thursdaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatefulAgentManualResourcePredictionThursdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            thursdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatefulAgentManualResourcePredictionThursdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeZoneName': timeZoneName,
      'tuesdaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatefulAgentManualResourcePredictionTuesdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            tuesdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatefulAgentManualResourcePredictionTuesdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wednesdaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatefulAgentManualResourcePredictionWednesdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            wednesdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatefulAgentManualResourcePredictionWednesdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allWeekSchedule: pulumi.decodeInput(
        map['allWeekSchedule'],
        pulumi.decodeInt,
      ),
      fridaySchedules: pulumi.decodeInput(
        map['fridaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgentManualResourcePredictionFridaySchedule
              .fromMap,
        ),
      ),
      mondaySchedules: pulumi.decodeInput(
        map['mondaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgentManualResourcePredictionMondaySchedule
              .fromMap,
        ),
      ),
      saturdaySchedules: pulumi.decodeInput(
        map['saturdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgentManualResourcePredictionSaturdaySchedule
              .fromMap,
        ),
      ),
      sundaySchedules: pulumi.decodeInput(
        map['sundaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgentManualResourcePredictionSundaySchedule
              .fromMap,
        ),
      ),
      thursdaySchedules: pulumi.decodeInput(
        map['thursdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgentManualResourcePredictionThursdaySchedule
              .fromMap,
        ),
      ),
      timeZoneName: pulumi.decodeInput(
        map['timeZoneName'],
        pulumi.decodeString,
      ),
      tuesdaySchedules: pulumi.decodeInput(
        map['tuesdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgentManualResourcePredictionTuesdaySchedule
              .fromMap,
        ),
      ),
      wednesdaySchedules: pulumi.decodeInput(
        map['wednesdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgentManualResourcePredictionWednesdaySchedule
              .fromMap,
        ),
      ),
    );
  }
}
