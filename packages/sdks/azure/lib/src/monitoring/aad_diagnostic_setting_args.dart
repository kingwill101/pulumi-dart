// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aad_diagnostic_setting_enabled_log.dart';

/// {@template pulumi_monitoring_aad_diagnostic_setting_aad_diagnostic_setting_args_doc}
/// The set of arguments for AadDiagnosticSetting.
/// {@endtemplate}
/// {@macro pulumi_monitoring_aad_diagnostic_setting_aad_diagnostic_setting_args_doc}
class const AadDiagnosticSettingArgs({
  /// One or more `enabledLog` blocks as defined below.
  final pulumi.Input<List<AadDiagnosticSettingEnabledLog>?>? enabledLogs,

  /// Specifies the ID of an Event Hub Namespace Authorization Rule used to send Diagnostics Data. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This can be sourced from the `azure.eventhub.EventHubNamespaceAuthorizationRule` resource and is different from a `azure.eventhub.AuthorizationRule` resource.
  final pulumi.Input<String?>? eventhubAuthorizationRuleId,

  /// Specifies the name of the Event Hub where Diagnostics Data should be sent. If not specified, the default Event Hub will be used. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? eventhubName,

  /// Specifies the ID of a Log Analytics Workspace where Diagnostics Data should be sent.
  final pulumi.Input<String?>? logAnalyticsWorkspaceId,

  /// The name which should be used for this Monitor Azure Active Directory Diagnostic Setting. Changing this forces a new Monitor Azure Active Directory Diagnostic Setting to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Storage Account where logs should be sent. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** One of `eventhubAuthorizationRuleId`, `logAnalyticsWorkspaceId` and `storageAccountId` must be specified.
  final pulumi.Input<String?>? storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledLogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AadDiagnosticSettingEnabledLog>,
            List<Map<String, dynamic>>
          >(
            enabledLogs,
            (value) =>
                pulumi.Input.encodeList<
                  AadDiagnosticSettingEnabledLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventhubAuthorizationRuleId': ?eventhubAuthorizationRuleId,
      'eventhubName': ?eventhubName,
      'logAnalyticsWorkspaceId': ?logAnalyticsWorkspaceId,
      'name': ?name,
      'storageAccountId': ?storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledLogs: pulumi.decodeOptionalInput(
        map['enabledLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          AadDiagnosticSettingEnabledLog.fromMap,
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
      logAnalyticsWorkspaceId: pulumi.decodeOptionalInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
