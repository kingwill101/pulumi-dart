// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_workspace_response_default_ingestion_settings.dart';
import 'azure_monitor_workspace_response_metrics.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAzureMonitorWorkspace.
class const GetAzureMonitorWorkspaceResult({
  /// The immutable Id of the Azure Monitor Workspace. This property is read-only.
  final String? accountId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Data Collection Rule and Endpoint used for ingestion by default.
  final AzureMonitorWorkspaceResponseDefaultIngestionSettings?
  defaultIngestionSettings,

  /// Resource entity tag (ETag)
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Properties related to the metrics container in the Azure Monitor Workspace
  final AzureMonitorWorkspaceResponseMetrics? metrics,

  /// The name of the resource
  final String? name,

  /// List of private endpoint connections
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// The provisioning state of the Azure Monitor Workspace. Set to Succeeded if everything is healthy.
  final String? provisioningState,

  /// Gets or sets allow or disallow public network access to Azure Monitor Workspace
  final String? publicNetworkAccess,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'azureApiVersion': ?azureApiVersion,
      'defaultIngestionSettings': ?defaultIngestionSettings?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'metrics': ?metrics?.toMap(),
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultIngestionSettings: pulumi.decodeNullableObject(
        map['defaultIngestionSettings'],
        AzureMonitorWorkspaceResponseDefaultIngestionSettings.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metrics: pulumi.decodeNullableObject(
        map['metrics'],
        AzureMonitorWorkspaceResponseMetrics.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
