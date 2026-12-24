// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_group_log_settings_response.dart';
import 'system_data_response.dart';

/// Result data returned by getManagementGroupDiagnosticSetting.
class const GetManagementGroupDiagnosticSettingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource Id for the event hub authorization rule.
  final String? eventHubAuthorizationRuleId,

  /// The name of the event hub. If none is specified, the default event hub will be selected.
  final String? eventHubName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The list of logs settings.
  final List<ManagementGroupLogSettingsResponse>? logs,

  /// The full ARM resource ID of the Marketplace resource to which you would like to send Diagnostic Logs.
  final String? marketplacePartnerId,

  /// The name of the resource
  final String? name,

  /// The service bus rule Id of the diagnostic setting. This is here to maintain backwards compatibility.
  final String? serviceBusRuleId,

  /// The resource ID of the storage account to which you would like to send Diagnostic Logs.
  final String? storageAccountId,

  /// The system metadata related to this resource.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The full ARM resource ID of the Log Analytics workspace to which you would like to send Diagnostic Logs. Example: /subscriptions/4b9e8510-67ab-4e9a-95a9-e2f1e570ea9c/resourceGroups/insights-integration/providers/Microsoft.OperationalInsights/workspaces/viruela2
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'eventHubAuthorizationRuleId': ?eventHubAuthorizationRuleId,
      'eventHubName': ?eventHubName,
      'id': ?id,
      'logs': ?switch (logs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagementGroupLogSettingsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'marketplacePartnerId': ?marketplacePartnerId,
      'name': ?name,
      'serviceBusRuleId': ?serviceBusRuleId,
      'storageAccountId': ?storageAccountId,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      eventHubAuthorizationRuleId: pulumi.decodeOptional(
        map['eventHubAuthorizationRuleId'],
        pulumi.decodeString,
      ),
      eventHubName: pulumi.decodeOptional(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logs: pulumi.decodeOptional(
        map['logs'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagementGroupLogSettingsResponse.fromMap,
        ),
      ),
      marketplacePartnerId: pulumi.decodeOptional(
        map['marketplacePartnerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceBusRuleId: pulumi.decodeOptional(
        map['serviceBusRuleId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
