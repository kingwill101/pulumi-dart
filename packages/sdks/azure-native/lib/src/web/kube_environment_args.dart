// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_logs_configuration.dart';
import 'arc_configuration.dart';
import 'container_apps_configuration.dart';
import 'extended_location.dart';

/// {@template pulumi_web_kube_environment_args_doc}
/// The set of arguments for KubeEnvironment.
/// {@endtemplate}
/// {@macro pulumi_web_kube_environment_args_doc}
class const KubeEnvironmentArgs({
  final pulumi.Input<String?>? aksResourceID,

  /// Cluster configuration which enables the log daemon to export
  /// app logs to a destination. Currently only "log-analytics" is
  /// supported
  final pulumi.Input<AppLogsConfiguration?>? appLogsConfiguration,

  /// Cluster configuration which determines the ARC cluster
  /// components types. Eg: Choosing between BuildService kind,
  /// FrontEnd Service ArtifactsStorageType etc.
  final pulumi.Input<ArcConfiguration?>? arcConfiguration,

  /// Cluster configuration for Container Apps Environments to configure Dapr Instrumentation Key and VNET Configuration
  final pulumi.Input<ContainerAppsConfiguration?>? containerAppsConfiguration,

  /// Type of Kubernetes Environment. Only supported for Container App Environments with value as Managed
  final pulumi.Input<String?>? environmentType,

  /// Extended Location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Only visible within Vnet/Subnet
  final pulumi.Input<bool?>? internalLoadBalancerEnabled,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the Kubernetes Environment.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Static IP of the KubeEnvironment
  final pulumi.Input<String?>? staticIp,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aksResourceID': ?aksResourceID,
      'appLogsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AppLogsConfiguration,
            Map<String, dynamic>
          >(appLogsConfiguration, (value) => value.toMap()),
      'arcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ArcConfiguration,
            Map<String, dynamic>
          >(arcConfiguration, (value) => value.toMap()),
      'containerAppsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerAppsConfiguration,
            Map<String, dynamic>
          >(containerAppsConfiguration, (value) => value.toMap()),
      'environmentType': ?environmentType,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'internalLoadBalancerEnabled': ?internalLoadBalancerEnabled,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'staticIp': ?staticIp,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aksResourceID: pulumi.decodeOptionalInput(
        map['aksResourceID'],
        pulumi.decodeString,
      ),
      appLogsConfiguration: pulumi.decodeOptionalObjectInput(
        map['appLogsConfiguration'],
        AppLogsConfiguration.fromMap,
      ),
      arcConfiguration: pulumi.decodeOptionalObjectInput(
        map['arcConfiguration'],
        ArcConfiguration.fromMap,
      ),
      containerAppsConfiguration: pulumi.decodeOptionalObjectInput(
        map['containerAppsConfiguration'],
        ContainerAppsConfiguration.fromMap,
      ),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      internalLoadBalancerEnabled: pulumi.decodeOptionalInput(
        map['internalLoadBalancerEnabled'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      staticIp: pulumi.decodeOptionalInput(
        map['staticIp'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
