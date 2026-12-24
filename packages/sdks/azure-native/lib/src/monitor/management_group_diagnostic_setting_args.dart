// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_group_log_settings.dart';

/// {@template pulumi_monitor_management_group_diagnostic_setting_args_doc}
/// The set of arguments for ManagementGroupDiagnosticSetting.
/// {@endtemplate}
/// {@macro pulumi_monitor_management_group_diagnostic_setting_args_doc}
class const ManagementGroupDiagnosticSettingArgs({
  /// The resource Id for the event hub authorization rule.
  final pulumi.Input<String?>? eventHubAuthorizationRuleId,

  /// The name of the event hub. If none is specified, the default event hub will be selected.
  final pulumi.Input<String?>? eventHubName,

  /// The list of logs settings.
  final pulumi.Input<List<ManagementGroupLogSettings>?>? logs,

  /// The management group id.
  required final pulumi.Input<String> managementGroupId,

  /// The full ARM resource ID of the Marketplace resource to which you would like to send Diagnostic Logs.
  final pulumi.Input<String?>? marketplacePartnerId,

  /// The name of the diagnostic setting.
  final pulumi.Input<String?>? name,

  /// The service bus rule Id of the diagnostic setting. This is here to maintain backwards compatibility.
  final pulumi.Input<String?>? serviceBusRuleId,

  /// The resource ID of the storage account to which you would like to send Diagnostic Logs.
  final pulumi.Input<String?>? storageAccountId,

  /// The full ARM resource ID of the Log Analytics workspace to which you would like to send Diagnostic Logs. Example: /subscriptions/4b9e8510-67ab-4e9a-95a9-e2f1e570ea9c/resourceGroups/insights-integration/providers/Microsoft.OperationalInsights/workspaces/viruela2
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHubAuthorizationRuleId': ?eventHubAuthorizationRuleId,
      'eventHubName': ?eventHubName,
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementGroupLogSettings>,
            List<Map<String, dynamic>>
          >(
            logs,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementGroupLogSettings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managementGroupId': managementGroupId,
      'marketplacePartnerId': ?marketplacePartnerId,
      'name': ?name,
      'serviceBusRuleId': ?serviceBusRuleId,
      'storageAccountId': ?storageAccountId,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHubAuthorizationRuleId: pulumi.decodeOptionalInput(
        map['eventHubAuthorizationRuleId'],
        pulumi.decodeString,
      ),
      eventHubName: pulumi.decodeOptionalInput(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      logs: pulumi.decodeOptionalInput(
        map['logs'],
        (value) =>
            pulumi.decodeObjectList(value, ManagementGroupLogSettings.fromMap),
      ),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      marketplacePartnerId: pulumi.decodeOptionalInput(
        map['marketplacePartnerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceBusRuleId: pulumi.decodeOptionalInput(
        map['serviceBusRuleId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
