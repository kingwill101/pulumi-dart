// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_logs_config.dart';
import 'enabled_config.dart';
import 'http_logs_config.dart';

/// {@template pulumi_web_web_app_diagnostic_logs_configuration_slot_args_doc}
/// The set of arguments for WebAppDiagnosticLogsConfigurationSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_diagnostic_logs_configuration_slot_args_doc}
class const WebAppDiagnosticLogsConfigurationSlotArgs({
  /// Application logs configuration.
  final pulumi.Input<ApplicationLogsConfig?>? applicationLogs,

  /// Detailed error messages configuration.
  final pulumi.Input<EnabledConfig?>? detailedErrorMessages,

  /// Failed requests tracing configuration.
  final pulumi.Input<EnabledConfig?>? failedRequestsTracing,

  /// HTTP logs configuration.
  final pulumi.Input<HttpLogsConfig?>? httpLogs,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API will get the logging configuration for the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationLogsConfig,
            Map<String, dynamic>
          >(applicationLogs, (value) => value.toMap()),
      'detailedErrorMessages':
          ?pulumi.Input.mapOptionalInputValue<
            EnabledConfig,
            Map<String, dynamic>
          >(detailedErrorMessages, (value) => value.toMap()),
      'failedRequestsTracing':
          ?pulumi.Input.mapOptionalInputValue<
            EnabledConfig,
            Map<String, dynamic>
          >(failedRequestsTracing, (value) => value.toMap()),
      'httpLogs':
          ?pulumi.Input.mapOptionalInputValue<
            HttpLogsConfig,
            Map<String, dynamic>
          >(httpLogs, (value) => value.toMap()),
      'kind': ?kind,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogs: pulumi.decodeOptionalObjectInput(
        map['applicationLogs'],
        ApplicationLogsConfig.fromMap,
      ),
      detailedErrorMessages: pulumi.decodeOptionalObjectInput(
        map['detailedErrorMessages'],
        EnabledConfig.fromMap,
      ),
      failedRequestsTracing: pulumi.decodeOptionalObjectInput(
        map['failedRequestsTracing'],
        EnabledConfig.fromMap,
      ),
      httpLogs: pulumi.decodeOptionalObjectInput(
        map['httpLogs'],
        HttpLogsConfig.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
