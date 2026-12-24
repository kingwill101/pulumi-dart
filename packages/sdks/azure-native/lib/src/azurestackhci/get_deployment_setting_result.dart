// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_configuration_response.dart';
import 'ece_reported_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDeploymentSetting.
class GetDeploymentSettingResult {
  /// Azure resource ids of Arc machines to be part of cluster.
  final List<String>? arcNodeResourceIds;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Scale units will contains list of deployment data
  final DeploymentConfigurationResponse? deploymentConfiguration;

  /// The deployment mode for cluster deployment.
  final String? deploymentMode;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The name of the resource
  final String? name;

  /// The intended operation for a cluster.
  final String? operationType;

  /// DeploymentSetting provisioning state
  final String? provisioningState;

  /// Deployment Status reported from cluster.
  final EceReportedPropertiesResponse? reportedProperties;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetDeploymentSettingResult].
  /// [arcNodeResourceIds] Azure resource ids of Arc machines to be part of cluster.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [deploymentConfiguration] Scale units will contains list of deployment data
  /// [deploymentMode] The deployment mode for cluster deployment.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [name] The name of the resource
  /// [operationType] The intended operation for a cluster.
  /// [provisioningState] DeploymentSetting provisioning state
  /// [reportedProperties] Deployment Status reported from cluster.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.arcNodeResourceIds,
    this.azureApiVersion,
    this.deploymentConfiguration,
    this.deploymentMode,
    this.id,
    this.name,
    String? operationType,
    this.provisioningState,
    this.reportedProperties,
    this.systemData,
    this.type,
  }) : operationType = operationType ?? 'ClusterProvisioning';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcNodeResourceIds': ?arcNodeResourceIds,
      'azureApiVersion': ?azureApiVersion,
      'deploymentConfiguration': ?deploymentConfiguration?.toMap(),
      'deploymentMode': ?deploymentMode,
      'id': ?id,
      'name': ?name,
      'operationType': ?operationType,
      'provisioningState': ?provisioningState,
      'reportedProperties': ?reportedProperties?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcNodeResourceIds: pulumi.decodeOptional(
        map['arcNodeResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deploymentConfiguration: pulumi.decodeNullableObject(
        map['deploymentConfiguration'],
        DeploymentConfigurationResponse.fromMap,
      ),
      deploymentMode: pulumi.decodeOptional(
        map['deploymentMode'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operationType: pulumi.decodeOptional(
        map['operationType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reportedProperties: pulumi.decodeNullableObject(
        map['reportedProperties'],
        EceReportedPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
