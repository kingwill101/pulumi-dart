// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_logs_config_response.dart';
import 'enabled_config_response.dart';
import 'http_logs_config_response.dart';
import 'system_data_response.dart';

/// Result data returned by getWebAppDiagnosticLogsConfigurationSlot.
class const GetWebAppDiagnosticLogsConfigurationSlotResult({
  /// Application logs configuration.
  final ApplicationLogsConfigResponse? applicationLogs,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Detailed error messages configuration.
  final EnabledConfigResponse? detailedErrorMessages,

  /// Failed requests tracing configuration.
  final EnabledConfigResponse? failedRequestsTracing,

  /// HTTP logs configuration.
  final HttpLogsConfigResponse? httpLogs,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs': ?applicationLogs?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'detailedErrorMessages': ?detailedErrorMessages?.toMap(),
      'failedRequestsTracing': ?failedRequestsTracing?.toMap(),
      'httpLogs': ?httpLogs?.toMap(),
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogs: pulumi.decodeNullableObject(
        map['applicationLogs'],
        ApplicationLogsConfigResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      detailedErrorMessages: pulumi.decodeNullableObject(
        map['detailedErrorMessages'],
        EnabledConfigResponse.fromMap,
      ),
      failedRequestsTracing: pulumi.decodeNullableObject(
        map['failedRequestsTracing'],
        EnabledConfigResponse.fromMap,
      ),
      httpLogs: pulumi.decodeNullableObject(
        map['httpLogs'],
        HttpLogsConfigResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
