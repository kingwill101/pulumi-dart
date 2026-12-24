// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_logs_configuration_response.dart';
import 'arc_configuration_response.dart';
import 'container_apps_configuration_response.dart';
import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getKubeEnvironment.
class const GetKubeEnvironmentResult({
  final String? aksResourceID,

  /// Cluster configuration which enables the log daemon to export
  /// app logs to a destination. Currently only "log-analytics" is
  /// supported
  final AppLogsConfigurationResponse? appLogsConfiguration,

  /// Cluster configuration which determines the ARC cluster
  /// components types. Eg: Choosing between BuildService kind,
  /// FrontEnd Service ArtifactsStorageType etc.
  final ArcConfigurationResponse? arcConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Cluster configuration for Container Apps Environments to configure Dapr Instrumentation Key and VNET Configuration
  final ContainerAppsConfigurationResponse? containerAppsConfiguration,

  /// Default Domain Name for the cluster
  final String? defaultDomain,

  /// Any errors that occurred during deployment or deployment validation
  final String? deploymentErrors,

  /// Type of Kubernetes Environment. Only supported for Container App Environments with value as Managed
  final String? environmentType,

  /// Extended Location.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Only visible within Vnet/Subnet
  final bool? internalLoadBalancerEnabled,

  /// Kind of resource.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the Kubernetes Environment.
  final String? provisioningState,

  /// Static IP of the KubeEnvironment
  final String? staticIp,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aksResourceID': ?aksResourceID,
      'appLogsConfiguration': ?appLogsConfiguration?.toMap(),
      'arcConfiguration': ?arcConfiguration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'containerAppsConfiguration': ?containerAppsConfiguration?.toMap(),
      'defaultDomain': ?defaultDomain,
      'deploymentErrors': ?deploymentErrors,
      'environmentType': ?environmentType,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'internalLoadBalancerEnabled': ?internalLoadBalancerEnabled,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'staticIp': ?staticIp,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aksResourceID: pulumi.decodeOptional(
        map['aksResourceID'],
        pulumi.decodeString,
      ),
      appLogsConfiguration: pulumi.decodeNullableObject(
        map['appLogsConfiguration'],
        AppLogsConfigurationResponse.fromMap,
      ),
      arcConfiguration: pulumi.decodeNullableObject(
        map['arcConfiguration'],
        ArcConfigurationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerAppsConfiguration: pulumi.decodeNullableObject(
        map['containerAppsConfiguration'],
        ContainerAppsConfigurationResponse.fromMap,
      ),
      defaultDomain: pulumi.decodeOptional(
        map['defaultDomain'],
        pulumi.decodeString,
      ),
      deploymentErrors: pulumi.decodeOptional(
        map['deploymentErrors'],
        pulumi.decodeString,
      ),
      environmentType: pulumi.decodeOptional(
        map['environmentType'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internalLoadBalancerEnabled: pulumi.decodeOptional(
        map['internalLoadBalancerEnabled'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      staticIp: pulumi.decodeOptional(map['staticIp'], pulumi.decodeString),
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
