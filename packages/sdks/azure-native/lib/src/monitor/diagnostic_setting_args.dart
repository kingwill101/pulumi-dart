// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_log_settings.dart';
import 'diagnostics_metric_settings.dart';

/// {@template pulumi_monitor_diagnostic_setting_args_doc}
/// The set of arguments for DiagnosticSetting.
/// {@endtemplate}
/// {@macro pulumi_monitor_diagnostic_setting_args_doc}
class const DiagnosticSettingArgs({
  /// The resource Id for the event hub authorization rule.
  final pulumi.Input<String?>? eventHubAuthorizationRuleId,

  /// The name of the event hub. If none is specified, the default event hub will be selected.
  final pulumi.Input<String?>? eventHubName,

  /// A string indicating whether the export to Log Analytics should use the default destination type, i.e. AzureDiagnostics, or use a destination type constructed as follows: &lt;normalized service identity&gt;_&lt;normalized category name&gt;. Possible values are: Dedicated and null (null is default.)
  final pulumi.Input<String?>? logAnalyticsDestinationType,

  /// The list of logs settings.
  final pulumi.Input<List<DiagnosticsLogSettings>?>? logs,

  /// The full ARM resource ID of the Marketplace resource to which you would like to send Diagnostic Logs.
  final pulumi.Input<String?>? marketplacePartnerId,

  /// The list of metric settings.
  final pulumi.Input<List<DiagnosticsMetricSettings>?>? metrics,

  /// The name of the diagnostic setting.
  final pulumi.Input<String?>? name,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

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
      'logAnalyticsDestinationType': ?logAnalyticsDestinationType,
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticsLogSettings>,
            List<Map<String, dynamic>>
          >(
            logs,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticsLogSettings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'marketplacePartnerId': ?marketplacePartnerId,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticsMetricSettings>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticsMetricSettings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'resourceUri': resourceUri,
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
      logAnalyticsDestinationType: pulumi.decodeOptionalInput(
        map['logAnalyticsDestinationType'],
        pulumi.decodeString,
      ),
      logs: pulumi.decodeOptionalInput(
        map['logs'],
        (value) =>
            pulumi.decodeObjectList(value, DiagnosticsLogSettings.fromMap),
      ),
      marketplacePartnerId: pulumi.decodeOptionalInput(
        map['marketplacePartnerId'],
        pulumi.decodeString,
      ),
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) =>
            pulumi.decodeObjectList(value, DiagnosticsMetricSettings.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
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
