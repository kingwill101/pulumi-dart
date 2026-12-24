// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_diagnostic_settings_response.dart';
import 'sampling_settings_response.dart';

/// Result data returned by getWorkspaceApiDiagnostic.
class const GetWorkspaceApiDiagnosticResult({
  /// Specifies for what type of messages sampling settings should not apply.
  final String? alwaysLog,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Diagnostic settings for incoming/outgoing HTTP messages to the Backend
  final PipelineDiagnosticSettingsResponse? backend,

  /// Diagnostic settings for incoming/outgoing HTTP messages to the Gateway.
  final PipelineDiagnosticSettingsResponse? frontend,

  /// Sets correlation protocol to use for Application Insights diagnostics.
  final String? httpCorrelationProtocol,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Log the ClientIP. Default is false.
  final bool? logClientIp,

  /// Resource Id of a target logger.
  final String? loggerId,

  /// Emit custom metrics via emit-metric policy. Applicable only to Application Insights diagnostic settings.
  final bool? metrics,

  /// The name of the resource
  final String? name,

  /// The format of the Operation Name for Application Insights telemetries. Default is Name.
  final String? operationNameFormat,

  /// Sampling settings for Diagnostic.
  final SamplingSettingsResponse? sampling,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The verbosity level applied to traces emitted by trace policies.
  final String? verbosity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysLog': ?alwaysLog,
      'azureApiVersion': ?azureApiVersion,
      'backend': ?backend?.toMap(),
      'frontend': ?frontend?.toMap(),
      'httpCorrelationProtocol': ?httpCorrelationProtocol,
      'id': ?id,
      'logClientIp': ?logClientIp,
      'loggerId': ?loggerId,
      'metrics': ?metrics,
      'name': ?name,
      'operationNameFormat': ?operationNameFormat,
      'sampling': ?sampling?.toMap(),
      'type': ?type,
      'verbosity': ?verbosity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysLog: pulumi.decodeOptional(map['alwaysLog'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backend: pulumi.decodeNullableObject(
        map['backend'],
        PipelineDiagnosticSettingsResponse.fromMap,
      ),
      frontend: pulumi.decodeNullableObject(
        map['frontend'],
        PipelineDiagnosticSettingsResponse.fromMap,
      ),
      httpCorrelationProtocol: pulumi.decodeOptional(
        map['httpCorrelationProtocol'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logClientIp: pulumi.decodeOptional(map['logClientIp'], pulumi.decodeBool),
      loggerId: pulumi.decodeOptional(map['loggerId'], pulumi.decodeString),
      metrics: pulumi.decodeOptional(map['metrics'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operationNameFormat: pulumi.decodeOptional(
        map['operationNameFormat'],
        pulumi.decodeString,
      ),
      sampling: pulumi.decodeNullableObject(
        map['sampling'],
        SamplingSettingsResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      verbosity: pulumi.decodeOptional(map['verbosity'], pulumi.decodeString),
    );
  }
}
