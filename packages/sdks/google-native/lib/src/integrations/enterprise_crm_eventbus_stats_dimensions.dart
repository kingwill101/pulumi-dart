// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_stats_dimensions_enum_filter_type.dart';
import 'enterprise_crm_eventbus_stats_dimensions_retry_attempt.dart';

class const EnterpriseCrmEventbusStatsDimensions({
  final pulumi.Input<String?>? clientId,

  /// Whether to include or exclude the enums matching the regex.
  final pulumi.Input<EnterpriseCrmEventbusStatsDimensionsEnumFilterType?>?
  enumFilterType,
  final pulumi.Input<String?>? errorEnumString,
  final pulumi.Input<EnterpriseCrmEventbusStatsDimensionsRetryAttempt?>?
  retryAttempt,
  final pulumi.Input<String?>? taskName,
  final pulumi.Input<String?>? taskNumber,

  /// Stats have been or will be aggregated on set fields for any semantically-meaningful combination.
  final pulumi.Input<String?>? triggerId,
  final pulumi.Input<String?>? warningEnumString,
  final pulumi.Input<String?>? workflowId,
  final pulumi.Input<String?>? workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'enumFilterType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusStatsDimensionsEnumFilterType,
            String
          >(enumFilterType, (value) => value.wireValue),
      'errorEnumString': ?errorEnumString,
      'retryAttempt':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusStatsDimensionsRetryAttempt,
            String
          >(retryAttempt, (value) => value.wireValue),
      'taskName': ?taskName,
      'taskNumber': ?taskNumber,
      'triggerId': ?triggerId,
      'warningEnumString': ?warningEnumString,
      'workflowId': ?workflowId,
      'workflowName': ?workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      enumFilterType: pulumi.decodeEnumOptionalInput(
        map['enumFilterType'],
        EnterpriseCrmEventbusStatsDimensionsEnumFilterType.fromValue,
      ),
      errorEnumString: pulumi.decodeOptionalInput(
        map['errorEnumString'],
        pulumi.decodeString,
      ),
      retryAttempt: pulumi.decodeEnumOptionalInput(
        map['retryAttempt'],
        EnterpriseCrmEventbusStatsDimensionsRetryAttempt.fromValue,
      ),
      taskName: pulumi.decodeOptionalInput(
        map['taskName'],
        pulumi.decodeString,
      ),
      taskNumber: pulumi.decodeOptionalInput(
        map['taskNumber'],
        pulumi.decodeString,
      ),
      triggerId: pulumi.decodeOptionalInput(
        map['triggerId'],
        pulumi.decodeString,
      ),
      warningEnumString: pulumi.decodeOptionalInput(
        map['warningEnumString'],
        pulumi.decodeString,
      ),
      workflowId: pulumi.decodeOptionalInput(
        map['workflowId'],
        pulumi.decodeString,
      ),
      workflowName: pulumi.decodeOptionalInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
