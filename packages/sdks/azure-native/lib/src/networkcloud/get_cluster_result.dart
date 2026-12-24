// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_output_settings_response.dart';
import 'cluster_available_upgrade_version_response.dart';
import 'cluster_capacity_response.dart';
import 'cluster_secret_archive_response.dart';
import 'cluster_update_strategy_response.dart';
import 'command_output_settings_response.dart';
import 'extended_location_response.dart';
import 'managed_resource_group_configuration_response.dart';
import 'managed_service_identity_response.dart';
import 'rack_definition_response.dart';
import 'runtime_protection_configuration_response.dart';
import 'secret_archive_settings_response.dart';
import 'service_principal_information_response.dart';
import 'system_data_response.dart';
import 'validation_threshold_response.dart';
import 'vulnerability_scanning_settings_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// The rack definition that is intended to reflect only a single rack in a single rack cluster, or an aggregator rack in a multi-rack cluster.
  final RackDefinitionResponse? aggregatorOrSingleRackDefinition,

  /// The settings for the log analytics workspace used for output of logs from this cluster.
  final AnalyticsOutputSettingsResponse? analyticsOutputSettings,

  /// Field Deprecated. The resource ID of the Log Analytics Workspace that will be used for storing relevant logs.
  final String? analyticsWorkspaceId,

  /// The list of cluster runtime version upgrades available for this cluster.
  final List<ClusterAvailableUpgradeVersionResponse>? availableUpgradeVersions,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The capacity supported by this cluster.
  final ClusterCapacityResponse? clusterCapacity,

  /// The latest heartbeat status between the cluster manager and the cluster.
  final String? clusterConnectionStatus,

  /// The extended location (custom location) that represents the cluster's control plane location. This extended location is used to route the requests of child objects of the cluster that are handled by the platform operator.
  final ExtendedLocationResponse? clusterExtendedLocation,

  /// The customer-provided location information to identify where the cluster resides.
  final String? clusterLocation,

  /// The latest connectivity status between cluster manager and the cluster.
  final String? clusterManagerConnectionStatus,

  /// The resource ID of the cluster manager that manages this cluster. This is set by the Cluster Manager when the cluster is created.
  final String? clusterManagerId,

  /// The service principal to be used by the cluster during Arc Appliance installation.
  final ServicePrincipalInformationResponse? clusterServicePrincipal,

  /// The type of rack configuration for the cluster.
  final String? clusterType,

  /// The current runtime version of the cluster.
  final String? clusterVersion,

  /// The settings for commands run in this cluster, such as bare metal machine run read only commands and data extracts.
  final CommandOutputSettingsResponse? commandOutputSettings,

  /// The validation threshold indicating the allowable failures of compute machines during environment validation and deployment.
  final ValidationThresholdResponse? computeDeploymentThreshold,

  /// The list of rack definitions for the compute racks in a multi-rack
  /// cluster, or an empty list in a single-rack cluster.
  final List<RackDefinitionResponse>? computeRackDefinitions,

  /// The current detailed status of the cluster.
  final String? detailedStatus,

  /// The descriptive message about the detailed status.
  final String? detailedStatusMessage,

  /// Resource ETag.
  final String? etag,

  /// The extended location of the cluster manager associated with the cluster.
  final ExtendedLocationResponse? extendedLocation,

  /// Field Deprecated. This field will not be populated in an upcoming version. The extended location (custom location) that represents the Hybrid AKS control plane location. This extended location is used when creating provisioned clusters (Hybrid AKS clusters).
  final ExtendedLocationResponse? hybridAksExtendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The identity for the resource.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The configuration of the managed resource group associated with the resource.
  final ManagedResourceGroupConfigurationResponse?
  managedResourceGroupConfiguration,

  /// The count of Manual Action Taken (MAT) events that have not been validated.
  final double? manualActionCount,

  /// The name of the resource
  final String? name,

  /// The resource ID of the Network Fabric associated with the cluster.
  final String? networkFabricId,

  /// The provisioning state of the cluster.
  final String? provisioningState,

  /// The settings for cluster runtime protection.
  final RuntimeProtectionConfigurationResponse? runtimeProtectionConfiguration,

  /// The configuration for use of a key vault to store secrets for later retrieval by the operator.
  final ClusterSecretArchiveResponse? secretArchive,

  /// The settings for the secret archive used to hold credentials for the cluster.
  final SecretArchiveSettingsResponse? secretArchiveSettings,

  /// The support end date of the runtime version of the cluster.
  final String? supportExpiryDate,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The strategy for updating the cluster.
  final ClusterUpdateStrategyResponse? updateStrategy,

  /// The settings for how security vulnerability scanning is applied to the cluster.
  final VulnerabilityScanningSettingsResponse? vulnerabilityScanningSettings,

  /// The list of workload resource IDs that are hosted within this cluster.
  final List<String>? workloadResourceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregatorOrSingleRackDefinition': ?aggregatorOrSingleRackDefinition
          ?.toMap(),
      'analyticsOutputSettings': ?analyticsOutputSettings?.toMap(),
      'analyticsWorkspaceId': ?analyticsWorkspaceId,
      'availableUpgradeVersions': ?switch (availableUpgradeVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ClusterAvailableUpgradeVersionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'clusterCapacity': ?clusterCapacity?.toMap(),
      'clusterConnectionStatus': ?clusterConnectionStatus,
      'clusterExtendedLocation': ?clusterExtendedLocation?.toMap(),
      'clusterLocation': ?clusterLocation,
      'clusterManagerConnectionStatus': ?clusterManagerConnectionStatus,
      'clusterManagerId': ?clusterManagerId,
      'clusterServicePrincipal': ?clusterServicePrincipal?.toMap(),
      'clusterType': ?clusterType,
      'clusterVersion': ?clusterVersion,
      'commandOutputSettings': ?commandOutputSettings?.toMap(),
      'computeDeploymentThreshold': ?computeDeploymentThreshold?.toMap(),
      'computeRackDefinitions': ?switch (computeRackDefinitions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RackDefinitionResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'hybridAksExtendedLocation': ?hybridAksExtendedLocation?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'managedResourceGroupConfiguration': ?managedResourceGroupConfiguration
          ?.toMap(),
      'manualActionCount': ?manualActionCount,
      'name': ?name,
      'networkFabricId': ?networkFabricId,
      'provisioningState': ?provisioningState,
      'runtimeProtectionConfiguration': ?runtimeProtectionConfiguration
          ?.toMap(),
      'secretArchive': ?secretArchive?.toMap(),
      'secretArchiveSettings': ?secretArchiveSettings?.toMap(),
      'supportExpiryDate': ?supportExpiryDate,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'updateStrategy': ?updateStrategy?.toMap(),
      'vulnerabilityScanningSettings': ?vulnerabilityScanningSettings?.toMap(),
      'workloadResourceIds': ?workloadResourceIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregatorOrSingleRackDefinition: pulumi.decodeNullableObject(
        map['aggregatorOrSingleRackDefinition'],
        RackDefinitionResponse.fromMap,
      ),
      analyticsOutputSettings: pulumi.decodeNullableObject(
        map['analyticsOutputSettings'],
        AnalyticsOutputSettingsResponse.fromMap,
      ),
      analyticsWorkspaceId: pulumi.decodeOptional(
        map['analyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      availableUpgradeVersions: pulumi.decodeOptional(
        map['availableUpgradeVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterAvailableUpgradeVersionResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterCapacity: pulumi.decodeNullableObject(
        map['clusterCapacity'],
        ClusterCapacityResponse.fromMap,
      ),
      clusterConnectionStatus: pulumi.decodeOptional(
        map['clusterConnectionStatus'],
        pulumi.decodeString,
      ),
      clusterExtendedLocation: pulumi.decodeNullableObject(
        map['clusterExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      clusterLocation: pulumi.decodeOptional(
        map['clusterLocation'],
        pulumi.decodeString,
      ),
      clusterManagerConnectionStatus: pulumi.decodeOptional(
        map['clusterManagerConnectionStatus'],
        pulumi.decodeString,
      ),
      clusterManagerId: pulumi.decodeOptional(
        map['clusterManagerId'],
        pulumi.decodeString,
      ),
      clusterServicePrincipal: pulumi.decodeNullableObject(
        map['clusterServicePrincipal'],
        ServicePrincipalInformationResponse.fromMap,
      ),
      clusterType: pulumi.decodeOptional(
        map['clusterType'],
        pulumi.decodeString,
      ),
      clusterVersion: pulumi.decodeOptional(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      commandOutputSettings: pulumi.decodeNullableObject(
        map['commandOutputSettings'],
        CommandOutputSettingsResponse.fromMap,
      ),
      computeDeploymentThreshold: pulumi.decodeNullableObject(
        map['computeDeploymentThreshold'],
        ValidationThresholdResponse.fromMap,
      ),
      computeRackDefinitions: pulumi.decodeOptional(
        map['computeRackDefinitions'],
        (value) =>
            pulumi.decodeObjectList(value, RackDefinitionResponse.fromMap),
      ),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hybridAksExtendedLocation: pulumi.decodeNullableObject(
        map['hybridAksExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedResourceGroupConfiguration: pulumi.decodeNullableObject(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfigurationResponse.fromMap,
      ),
      manualActionCount: pulumi.decodeOptional(
        map['manualActionCount'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkFabricId: pulumi.decodeOptional(
        map['networkFabricId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runtimeProtectionConfiguration: pulumi.decodeNullableObject(
        map['runtimeProtectionConfiguration'],
        RuntimeProtectionConfigurationResponse.fromMap,
      ),
      secretArchive: pulumi.decodeNullableObject(
        map['secretArchive'],
        ClusterSecretArchiveResponse.fromMap,
      ),
      secretArchiveSettings: pulumi.decodeNullableObject(
        map['secretArchiveSettings'],
        SecretArchiveSettingsResponse.fromMap,
      ),
      supportExpiryDate: pulumi.decodeOptional(
        map['supportExpiryDate'],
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
      updateStrategy: pulumi.decodeNullableObject(
        map['updateStrategy'],
        ClusterUpdateStrategyResponse.fromMap,
      ),
      vulnerabilityScanningSettings: pulumi.decodeNullableObject(
        map['vulnerabilityScanningSettings'],
        VulnerabilityScanningSettingsResponse.fromMap,
      ),
      workloadResourceIds: pulumi.decodeOptional(
        map['workloadResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
