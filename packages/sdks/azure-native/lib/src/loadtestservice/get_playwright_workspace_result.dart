// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getPlaywrightWorkspace.
class GetPlaywrightWorkspaceResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The workspace data plane service API URI.
  final String? dataplaneUri;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Enables the workspace to use local authentication through service access tokens for operations.
  final String? localAuth;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// The status of the last resource operation.
  final String? provisioningState;

  /// Controls the connection region for client workers to cloud-hosted browsers. When enabled, workers connect to browsers in the closest Azure region for lower latency. When disabled, workers connect to browsers in the Azure region where the workspace was created.
  final String? regionalAffinity;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The workspace ID in GUID format.
  final String? workspaceId;

  /// Creates a new [GetPlaywrightWorkspaceResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [dataplaneUri] The workspace data plane service API URI.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [localAuth] Enables the workspace to use local authentication through service access tokens for operations.
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [provisioningState] The status of the last resource operation.
  /// [regionalAffinity] Controls the connection region for client workers to cloud-hosted browsers. When enabled, workers connect to browsers in the closest Azure region for lower latency. When disabled, workers connect to browsers in the Azure region where the workspace was created.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [workspaceId] The workspace ID in GUID format.
  new({
    this.azureApiVersion,
    this.dataplaneUri,
    this.id,
    String? localAuth,
    this.location,
    this.name,
    this.provisioningState,
    String? regionalAffinity,
    this.systemData,
    this.tags,
    this.type,
    this.workspaceId,
  }) : localAuth = localAuth ?? 'Disabled',
       regionalAffinity = regionalAffinity ?? 'Enabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataplaneUri': ?dataplaneUri,
      'id': ?id,
      'localAuth': ?localAuth,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'regionalAffinity': ?regionalAffinity,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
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
      dataplaneUri: pulumi.decodeOptional(
        map['dataplaneUri'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localAuth: pulumi.decodeOptional(map['localAuth'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      regionalAffinity: pulumi.decodeOptional(
        map['regionalAffinity'],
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
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
