// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_queue_properties_cors_rule.dart';
import 'account_queue_properties_hour_metrics.dart';
import 'account_queue_properties_logging.dart';
import 'account_queue_properties_minute_metrics.dart';

/// {@template pulumi_storage_account_queue_properties_account_queue_properties_args_doc}
/// The set of arguments for AccountQueueProperties.
/// {@endtemplate}
/// {@macro pulumi_storage_account_queue_properties_account_queue_properties_args_doc}
class const AccountQueuePropertiesArgs({
  /// A `corsRule` block as defined above.
  final pulumi.Input<List<AccountQueuePropertiesCorsRule>?>? corsRules,

  /// A `hourMetrics` block as defined below.
  ///
  /// &gt; **Note:** At least one of `corsRule`, `logging`, `minuteMetrics`, or `hourMetrics` must be specified.
  final pulumi.Input<AccountQueuePropertiesHourMetrics?>? hourMetrics,

  /// A `logging` block as defined below.
  final pulumi.Input<AccountQueuePropertiesLogging?>? logging,

  /// A `minuteMetrics` block as defined below.
  final pulumi.Input<AccountQueuePropertiesMinuteMetrics?>? minuteMetrics,

  /// The ID of the Storage Account to set Queue Properties on. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountQueuePropertiesCorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<
                  AccountQueuePropertiesCorsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hourMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            AccountQueuePropertiesHourMetrics,
            Map<String, dynamic>
          >(hourMetrics, (value) => value.toMap()),
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            AccountQueuePropertiesLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'minuteMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            AccountQueuePropertiesMinuteMetrics,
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
          AccountQueuePropertiesCorsRule.fromMap,
        ),
      ),
      hourMetrics: pulumi.decodeOptionalObjectInput(
        map['hourMetrics'],
        AccountQueuePropertiesHourMetrics.fromMap,
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        AccountQueuePropertiesLogging.fromMap,
      ),
      minuteMetrics: pulumi.decodeOptionalObjectInput(
        map['minuteMetrics'],
        AccountQueuePropertiesMinuteMetrics.fromMap,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
