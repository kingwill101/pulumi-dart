// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_dev_ops_pool_stateless_agent_manual_resource_prediction_friday_schedule.dart';
import 'get_managed_dev_ops_pool_stateless_agent_manual_resource_prediction_monday_schedule.dart';
import 'get_managed_dev_ops_pool_stateless_agent_manual_resource_prediction_saturday_schedule.dart';
import 'get_managed_dev_ops_pool_stateless_agent_manual_resource_prediction_sunday_schedule.dart';
import 'get_managed_dev_ops_pool_stateless_agent_manual_resource_prediction_thursday_schedule.dart';
import 'get_managed_dev_ops_pool_stateless_agent_manual_resource_prediction_tuesday_schedule.dart';
import 'get_managed_dev_ops_pool_stateless_agent_manual_resource_prediction_wednesday_schedule.dart';

class const GetManagedDevOpsPoolStatelessAgentManualResourcePrediction({
  /// A number of agents available 24/7 all week.
  required final pulumi.Input<int> allWeekSchedule,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatelessAgentManualResourcePredictionFridaySchedule
    >
  >
  fridaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatelessAgentManualResourcePredictionMondaySchedule
    >
  >
  mondaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatelessAgentManualResourcePredictionSaturdaySchedule
    >
  >
  saturdaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatelessAgentManualResourcePredictionSundaySchedule
    >
  >
  sundaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatelessAgentManualResourcePredictionThursdaySchedule
    >
  >
  thursdaySchedules,

  /// The time zone for the predictions data to be provisioned at.
  required final pulumi.Input<String> timeZoneName,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatelessAgentManualResourcePredictionTuesdaySchedule
    >
  >
  tuesdaySchedules,

  /// One or more `dailySchedule` blocks as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule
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
              GetManagedDevOpsPoolStatelessAgentManualResourcePredictionFridaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            fridaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatelessAgentManualResourcePredictionFridaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mondaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatelessAgentManualResourcePredictionMondaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            mondaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatelessAgentManualResourcePredictionMondaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'saturdaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatelessAgentManualResourcePredictionSaturdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            saturdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatelessAgentManualResourcePredictionSaturdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sundaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatelessAgentManualResourcePredictionSundaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            sundaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatelessAgentManualResourcePredictionSundaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'thursdaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatelessAgentManualResourcePredictionThursdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            thursdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatelessAgentManualResourcePredictionThursdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeZoneName': timeZoneName,
      'tuesdaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatelessAgentManualResourcePredictionTuesdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            tuesdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatelessAgentManualResourcePredictionTuesdaySchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wednesdaySchedules':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule
            >,
            List<Map<String, dynamic>>
          >(
            wednesdaySchedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule,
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
          GetManagedDevOpsPoolStatelessAgentManualResourcePredictionFridaySchedule
              .fromMap,
        ),
      ),
      mondaySchedules: pulumi.decodeInput(
        map['mondaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatelessAgentManualResourcePredictionMondaySchedule
              .fromMap,
        ),
      ),
      saturdaySchedules: pulumi.decodeInput(
        map['saturdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatelessAgentManualResourcePredictionSaturdaySchedule
              .fromMap,
        ),
      ),
      sundaySchedules: pulumi.decodeInput(
        map['sundaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatelessAgentManualResourcePredictionSundaySchedule
              .fromMap,
        ),
      ),
      thursdaySchedules: pulumi.decodeInput(
        map['thursdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatelessAgentManualResourcePredictionThursdaySchedule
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
          GetManagedDevOpsPoolStatelessAgentManualResourcePredictionTuesdaySchedule
              .fromMap,
        ),
      ),
      wednesdaySchedules: pulumi.decodeInput(
        map['wednesdaySchedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatelessAgentManualResourcePredictionWednesdaySchedule
              .fromMap,
        ),
      ),
    );
  }
}
