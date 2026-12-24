// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_log_settings_response.dart';
import 'diagnostics_metric_settings_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDiagnosticSetting.
class const GetDiagnosticSettingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource Id for the event hub authorization rule.
  final String? eventHubAuthorizationRuleId,

  /// The name of the event hub. If none is specified, the default event hub will be selected.
  final String? eventHubName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// A string indicating whether the export to Log Analytics should use the default destination type, i.e. AzureDiagnostics, or use a destination type constructed as follows: &lt;normalized service identity&gt;_&lt;normalized category name&gt;. Possible values are: Dedicated and null (null is default.)
  final String? logAnalyticsDestinationType,

  /// The list of logs settings.
  final List<DiagnosticsLogSettingsResponse>? logs,

  /// The full ARM resource ID of the Marketplace resource to which you would like to send Diagnostic Logs.
  final String? marketplacePartnerId,

  /// The list of metric settings.
  final List<DiagnosticsMetricSettingsResponse>? metrics,

  /// The name of the resource
  final String? name,

  /// The service bus rule Id of the diagnostic setting. This is here to maintain backwards compatibility.
  final String? serviceBusRuleId,

  /// The resource ID of the storage account to which you would like to send Diagnostic Logs.
  final String? storageAccountId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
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
      'logAnalyticsDestinationType': ?logAnalyticsDestinationType,
      'logs': ?switch (logs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DiagnosticsLogSettingsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'marketplacePartnerId': ?marketplacePartnerId,
      'metrics': ?switch (metrics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DiagnosticsMetricSettingsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
      logAnalyticsDestinationType: pulumi.decodeOptional(
        map['logAnalyticsDestinationType'],
        pulumi.decodeString,
      ),
      logs: pulumi.decodeOptional(
        map['logs'],
        (value) => pulumi.decodeObjectList(
          value,
          DiagnosticsLogSettingsResponse.fromMap,
        ),
      ),
      marketplacePartnerId: pulumi.decodeOptional(
        map['marketplacePartnerId'],
        pulumi.decodeString,
      ),
      metrics: pulumi.decodeOptional(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          DiagnosticsMetricSettingsResponse.fromMap,
        ),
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
