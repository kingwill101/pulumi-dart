// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_policy_condition_condition_sql_daily_execution_time.dart';

class const AlertPolicyConditionConditionSqlDaily({
  /// The time of day (in UTC) at which the query should run. If left
  /// unspecified, the server picks an arbitrary time of day and runs
  /// the query at the same time each day.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionSqlDailyExecutionTime?>?
  executionTime,

  /// The number of days between runs. Must be greater than or equal
  /// to 1 day and less than or equal to 30 days.
  required final pulumi.Input<int> periodicity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionTime':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionSqlDailyExecutionTime,
            Map<String, dynamic>
          >(executionTime, (value) => value.toMap()),
      'periodicity': periodicity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionTime: pulumi.decodeOptionalObjectInput(
        map['executionTime'],
        AlertPolicyConditionConditionSqlDailyExecutionTime.fromMap,
      ),
      periodicity: pulumi.decodeInput(map['periodicity'], pulumi.decodeInt),
    );
  }
}
