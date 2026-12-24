// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_setting_enabled_log.dart';
import 'diagnostic_setting_enabled_metric.dart';
import 'diagnostic_setting_metric.dart';

/// {@template pulumi_monitoring_diagnostic_setting_diagnostic_setting_args_doc}
/// The set of arguments for DiagnosticSetting.
/// {@endtemplate}
/// {@macro pulumi_monitoring_diagnostic_setting_diagnostic_setting_args_doc}
class const DiagnosticSettingArgs({
  /// One or more `enabledLog` blocks as defined below.
  ///
  /// &gt; **Note:** At least one `enabledLog` or `enabledMetric` block must be specified. At least one type of Log or Metric must be enabled.
  final pulumi.Input<List<DiagnosticSettingEnabledLog>?>? enabledLogs,

  /// One or more `enabledMetric` blocks as defined below.
  ///
  /// &gt; **Note:** At least one `enabledLog` or `enabledMetric` block must be specified.
  final pulumi.Input<List<DiagnosticSettingEnabledMetric>?>? enabledMetrics,

  /// Specifies the ID of an Event Hub Namespace Authorization Rule used to send Diagnostics Data.
  ///
  /// &gt; **NOTE:** This can be sourced from the `azure.eventhub.EventHubNamespaceAuthorizationRule` resource and is different from a `azure.eventhub.AuthorizationRule` resource.
  ///
  /// &gt; **NOTE:** At least one of `eventhubAuthorizationRuleId`, `logAnalyticsWorkspaceId`, `partnerSolutionId` and `storageAccountId` must be specified.
  final pulumi.Input<String?>? eventhubAuthorizationRuleId,

  /// Specifies the name of the Event Hub where Diagnostics Data should be sent.
  ///
  /// &gt; **NOTE:** If this isn't specified then the default Event Hub will be used.
  final pulumi.Input<String?>? eventhubName,

  /// Possible values are `AzureDiagnostics` and `Dedicated`. When set to `Dedicated`, logs sent to a Log Analytics workspace will go into resource specific tables, instead of the legacy `AzureDiagnostics` table.
  ///
  /// &gt; **NOTE:** This setting will only have an effect if a `logAnalyticsWorkspaceId` is provided. For some target resource type (e.g., Key Vault), this field is unconfigurable. Please see [resource types](https://learn.microsoft.com/en-us/azure/azure-monitor/reference/tables/azurediagnostics#resource-types) for services that use each method. Please [see the documentation](https://docs.microsoft.com/azure/azure-monitor/platform/diagnostic-logs-stream-log-store#azure-diagnostics-vs-resource-specific) for details on the differences between destination types.
  final pulumi.Input<String?>? logAnalyticsDestinationType,

  /// Specifies the ID of a Log Analytics Workspace where Diagnostics Data should be sent.
  ///
  /// &gt; **NOTE:** At least one of `eventhubAuthorizationRuleId`, `logAnalyticsWorkspaceId`, `partnerSolutionId` and `storageAccountId` must be specified.
  final pulumi.Input<String?>? logAnalyticsWorkspaceId,
  final pulumi.Input<List<DiagnosticSettingMetric>?>? metrics,

  /// Specifies the name of the Diagnostic Setting. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** If the name is set to 'service' it will not be possible to fully delete the diagnostic setting. This is due to legacy API support.
  final pulumi.Input<String?>? name,

  /// The ID of the market partner solution where Diagnostics Data should be sent. For potential partner integrations, [click to learn more about partner integration](https://learn.microsoft.com/en-us/azure/partner-solutions/overview).
  ///
  /// &gt; **NOTE:** At least one of `eventhubAuthorizationRuleId`, `logAnalyticsWorkspaceId`, `partnerSolutionId` and `storageAccountId` must be specified.
  final pulumi.Input<String?>? partnerSolutionId,

  /// The ID of the Storage Account where logs should be sent.
  ///
  /// &gt; **NOTE:** At least one of `eventhubAuthorizationRuleId`, `logAnalyticsWorkspaceId`, `partnerSolutionId` and `storageAccountId` must be specified.
  final pulumi.Input<String?>? storageAccountId,

  /// The ID of an existing Resource on which to configure Diagnostic Settings. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledLogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticSettingEnabledLog>,
            List<Map<String, dynamic>>
          >(
            enabledLogs,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticSettingEnabledLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabledMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticSettingEnabledMetric>,
            List<Map<String, dynamic>>
          >(
            enabledMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticSettingEnabledMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventhubAuthorizationRuleId': ?eventhubAuthorizationRuleId,
      'eventhubName': ?eventhubName,
      'logAnalyticsDestinationType': ?logAnalyticsDestinationType,
      'logAnalyticsWorkspaceId': ?logAnalyticsWorkspaceId,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiagnosticSettingMetric>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  DiagnosticSettingMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'partnerSolutionId': ?partnerSolutionId,
      'storageAccountId': ?storageAccountId,
      'targetResourceId': targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledLogs: pulumi.decodeOptionalInput(
        map['enabledLogs'],
        (value) =>
            pulumi.decodeObjectList(value, DiagnosticSettingEnabledLog.fromMap),
      ),
      enabledMetrics: pulumi.decodeOptionalInput(
        map['enabledMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          DiagnosticSettingEnabledMetric.fromMap,
        ),
      ),
      eventhubAuthorizationRuleId: pulumi.decodeOptionalInput(
        map['eventhubAuthorizationRuleId'],
        pulumi.decodeString,
      ),
      eventhubName: pulumi.decodeOptionalInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      logAnalyticsDestinationType: pulumi.decodeOptionalInput(
        map['logAnalyticsDestinationType'],
        pulumi.decodeString,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeOptionalInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) =>
            pulumi.decodeObjectList(value, DiagnosticSettingMetric.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partnerSolutionId: pulumi.decodeOptionalInput(
        map['partnerSolutionId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
