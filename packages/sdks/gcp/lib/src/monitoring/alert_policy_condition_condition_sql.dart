// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_policy_condition_condition_sql_boolean_test.dart';
import 'alert_policy_condition_condition_sql_daily.dart';
import 'alert_policy_condition_condition_sql_hourly.dart';
import 'alert_policy_condition_condition_sql_minutes.dart';
import 'alert_policy_condition_condition_sql_row_count_test.dart';

class const AlertPolicyConditionConditionSql({
  /// A test that uses an alerting result in a boolean column produced by the SQL query.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionSqlBooleanTest?>? booleanTest,

  /// Used to schedule the query to run every so many days.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionSqlDaily?>? daily,

  /// Used to schedule the query to run every so many hours.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionSqlHourly?>? hourly,

  /// Used to schedule the query to run every so many minutes.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionSqlMinutes?>? minutes,

  /// The Log Analytics SQL query to run, as a string.  The query must
  /// conform to the required shape. Specifically, the query must not try to
  /// filter the input by time.  A filter will automatically be applied
  /// to filter the input so that the query receives all rows received
  /// since the last time the query was run.
  required final pulumi.Input<String> query,

  /// A test that checks if the number of rows in the result set violates some threshold.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionSqlRowCountTest?>?
  rowCountTest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanTest':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionSqlBooleanTest,
            Map<String, dynamic>
          >(booleanTest, (value) => value.toMap()),
      'daily':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionSqlDaily,
            Map<String, dynamic>
          >(daily, (value) => value.toMap()),
      'hourly':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionSqlHourly,
            Map<String, dynamic>
          >(hourly, (value) => value.toMap()),
      'minutes':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionSqlMinutes,
            Map<String, dynamic>
          >(minutes, (value) => value.toMap()),
      'query': query,
      'rowCountTest':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionSqlRowCountTest,
            Map<String, dynamic>
          >(rowCountTest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanTest: pulumi.decodeOptionalObjectInput(
        map['booleanTest'],
        AlertPolicyConditionConditionSqlBooleanTest.fromMap,
      ),
      daily: pulumi.decodeOptionalObjectInput(
        map['daily'],
        AlertPolicyConditionConditionSqlDaily.fromMap,
      ),
      hourly: pulumi.decodeOptionalObjectInput(
        map['hourly'],
        AlertPolicyConditionConditionSqlHourly.fromMap,
      ),
      minutes: pulumi.decodeOptionalObjectInput(
        map['minutes'],
        AlertPolicyConditionConditionSqlMinutes.fromMap,
      ),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      rowCountTest: pulumi.decodeOptionalObjectInput(
        map['rowCountTest'],
        AlertPolicyConditionConditionSqlRowCountTest.fromMap,
      ),
    );
  }
}
