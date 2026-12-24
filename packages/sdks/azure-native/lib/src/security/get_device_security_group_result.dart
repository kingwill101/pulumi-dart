// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowlist_custom_alert_rule_response.dart';
import 'denylist_custom_alert_rule_response.dart';
import 'system_data_response.dart';
import 'threshold_custom_alert_rule_response.dart';
import 'time_window_custom_alert_rule_response.dart';

/// Result data returned by getDeviceSecurityGroup.
class const GetDeviceSecurityGroupResult({
  /// The allow-list custom alert rules.
  final List<AllowlistCustomAlertRuleResponse>? allowlistRules,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The deny-list custom alert rules.
  final List<DenylistCustomAlertRuleResponse>? denylistRules,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The list of custom alert threshold rules.
  final List<ThresholdCustomAlertRuleResponse>? thresholdRules,

  /// The list of custom alert time-window rules.
  final List<TimeWindowCustomAlertRuleResponse>? timeWindowRules,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlistRules': ?switch (allowlistRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AllowlistCustomAlertRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'denylistRules': ?switch (denylistRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DenylistCustomAlertRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'thresholdRules': ?switch (thresholdRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ThresholdCustomAlertRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'timeWindowRules': ?switch (timeWindowRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TimeWindowCustomAlertRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlistRules: pulumi.decodeOptional(
        map['allowlistRules'],
        (value) => pulumi.decodeObjectList(
          value,
          AllowlistCustomAlertRuleResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      denylistRules: pulumi.decodeOptional(
        map['denylistRules'],
        (value) => pulumi.decodeObjectList(
          value,
          DenylistCustomAlertRuleResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      thresholdRules: pulumi.decodeOptional(
        map['thresholdRules'],
        (value) => pulumi.decodeObjectList(
          value,
          ThresholdCustomAlertRuleResponse.fromMap,
        ),
      ),
      timeWindowRules: pulumi.decodeOptional(
        map['timeWindowRules'],
        (value) => pulumi.decodeObjectList(
          value,
          TimeWindowCustomAlertRuleResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
