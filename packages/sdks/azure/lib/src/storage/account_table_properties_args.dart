// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_table_properties_cors_rule.dart';
import 'account_table_properties_hour_metrics.dart';
import 'account_table_properties_logging.dart';
import 'account_table_properties_minute_metrics.dart';

/// {@template pulumi_storage_account_table_properties_account_table_properties_args_doc}
/// The set of arguments for AccountTableProperties.
/// {@endtemplate}
/// {@macro pulumi_storage_account_table_properties_account_table_properties_args_doc}
class const AccountTablePropertiesArgs({
  /// A `corsRule` block as defined below.
  final pulumi.Input<List<AccountTablePropertiesCorsRule>?>? corsRules,

  /// A `hourMetrics` block as defined below.
  ///
  /// &gt; **Note:** At least one of `corsRule`, `logging`, `minuteMetrics`, or `hourMetrics` must be specified.
  final pulumi.Input<AccountTablePropertiesHourMetrics?>? hourMetrics,

  /// A `logging` block as defined below.
  final pulumi.Input<AccountTablePropertiesLogging?>? logging,

  /// A `minuteMetrics` block as defined below.
  final pulumi.Input<AccountTablePropertiesMinuteMetrics?>? minuteMetrics,

  /// The ID of the Storage Account to set Table Properties on. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountTablePropertiesCorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<
                  AccountTablePropertiesCorsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hourMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            AccountTablePropertiesHourMetrics,
            Map<String, dynamic>
          >(hourMetrics, (value) => value.toMap()),
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            AccountTablePropertiesLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'minuteMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            AccountTablePropertiesMinuteMetrics,
            Map<String, dynamic>
          >(minuteMetrics, (value) => value.toMap()),
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corsRules: pulumi.decodeOptionalInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountTablePropertiesCorsRule.fromMap,
        ),
      ),
      hourMetrics: pulumi.decodeOptionalObjectInput(
        map['hourMetrics'],
        AccountTablePropertiesHourMetrics.fromMap,
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        AccountTablePropertiesLogging.fromMap,
      ),
      minuteMetrics: pulumi.decodeOptionalObjectInput(
        map['minuteMetrics'],
        AccountTablePropertiesMinuteMetrics.fromMap,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
