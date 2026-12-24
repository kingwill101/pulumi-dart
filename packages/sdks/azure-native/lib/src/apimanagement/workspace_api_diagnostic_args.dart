// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_diagnostic_settings.dart';
import 'sampling_settings.dart';

/// {@template pulumi_apimanagement_workspace_api_diagnostic_args_doc}
/// The set of arguments for WorkspaceApiDiagnostic.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_api_diagnostic_args_doc}
class const WorkspaceApiDiagnosticArgs({
  /// Specifies for what type of messages sampling settings should not apply.
  final pulumi.Input<dynamic>? alwaysLog,

  /// API identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> apiId,

  /// Diagnostic settings for incoming/outgoing HTTP messages to the Backend
  final pulumi.Input<PipelineDiagnosticSettings?>? backend,

  /// Diagnostic identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? diagnosticId,

  /// Diagnostic settings for incoming/outgoing HTTP messages to the Gateway.
  final pulumi.Input<PipelineDiagnosticSettings?>? frontend,

  /// Sets correlation protocol to use for Application Insights diagnostics.
  final pulumi.Input<dynamic>? httpCorrelationProtocol,

  /// Log the ClientIP. Default is false.
  final pulumi.Input<bool?>? logClientIp,

  /// Resource Id of a target logger.
  required final pulumi.Input<String> loggerId,

  /// Emit custom metrics via emit-metric policy. Applicable only to Application Insights diagnostic settings.
  final pulumi.Input<bool?>? metrics,

  /// The format of the Operation Name for Application Insights telemetries. Default is Name.
  final pulumi.Input<dynamic>? operationNameFormat,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Sampling settings for Diagnostic.
  final pulumi.Input<SamplingSettings?>? sampling,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// The verbosity level applied to traces emitted by trace policies.
  final pulumi.Input<dynamic>? verbosity,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysLog': ?alwaysLog,
      'apiId': apiId,
      'backend':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineDiagnosticSettings,
            Map<String, dynamic>
          >(backend, (value) => value.toMap()),
      'diagnosticId': ?diagnosticId,
      'frontend':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineDiagnosticSettings,
            Map<String, dynamic>
          >(frontend, (value) => value.toMap()),
      'httpCorrelationProtocol': ?httpCorrelationProtocol,
      'logClientIp': ?logClientIp,
      'loggerId': loggerId,
      'metrics': ?metrics,
      'operationNameFormat': ?operationNameFormat,
      'resourceGroupName': resourceGroupName,
      'sampling':
          ?pulumi.Input.mapOptionalInputValue<
            SamplingSettings,
            Map<String, dynamic>
          >(sampling, (value) => value.toMap()),
      'serviceName': serviceName,
      'verbosity': ?verbosity,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysLog: pulumi.decodeOptionalInput(map['alwaysLog'], (value) => value),
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      backend: pulumi.decodeOptionalObjectInput(
        map['backend'],
        PipelineDiagnosticSettings.fromMap,
      ),
      diagnosticId: pulumi.decodeOptionalInput(
        map['diagnosticId'],
        pulumi.decodeString,
      ),
      frontend: pulumi.decodeOptionalObjectInput(
        map['frontend'],
        PipelineDiagnosticSettings.fromMap,
      ),
      httpCorrelationProtocol: pulumi.decodeOptionalInput(
        map['httpCorrelationProtocol'],
        (value) => value,
      ),
      logClientIp: pulumi.decodeOptionalInput(
        map['logClientIp'],
        pulumi.decodeBool,
      ),
      loggerId: pulumi.decodeInput(map['loggerId'], pulumi.decodeString),
      metrics: pulumi.decodeOptionalInput(map['metrics'], pulumi.decodeBool),
      operationNameFormat: pulumi.decodeOptionalInput(
        map['operationNameFormat'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sampling: pulumi.decodeOptionalObjectInput(
        map['sampling'],
        SamplingSettings.fromMap,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      verbosity: pulumi.decodeOptionalInput(map['verbosity'], (value) => value),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
