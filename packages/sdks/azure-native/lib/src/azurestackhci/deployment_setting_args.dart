// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_configuration.dart';

/// {@template pulumi_azurestackhci_deployment_setting_args_doc}
/// The set of arguments for DeploymentSetting.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_deployment_setting_args_doc}
class DeploymentSettingArgs {
  /// Azure resource ids of Arc machines to be part of cluster.
  final pulumi.Input<List<String>> arcNodeResourceIds;

  /// The name of the cluster.
  final pulumi.Input<String> clusterName;

  /// Scale units will contains list of deployment data
  final pulumi.Input<DeploymentConfiguration> deploymentConfiguration;

  /// The deployment mode for cluster deployment.
  final pulumi.Input<dynamic> deploymentMode;

  /// Name of Deployment Setting
  final pulumi.Input<String?>? deploymentSettingsName;

  /// The intended operation for a cluster.
  final pulumi.Input<dynamic>? operationType;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Creates a new [DeploymentSettingArgs].
  /// [arcNodeResourceIds] Azure resource ids of Arc machines to be part of cluster.
  /// [clusterName] The name of the cluster.
  /// [deploymentConfiguration] Scale units will contains list of deployment data
  /// [deploymentMode] The deployment mode for cluster deployment.
  /// [deploymentSettingsName] Name of Deployment Setting
  /// [operationType] The intended operation for a cluster.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  new({
    required this.arcNodeResourceIds,
    required this.clusterName,
    required this.deploymentConfiguration,
    required this.deploymentMode,
    this.deploymentSettingsName,
    pulumi.Input<dynamic>? operationType,
    required this.resourceGroupName,
  }) : operationType =
           operationType ?? pulumi.Input.fromValue('ClusterProvisioning');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcNodeResourceIds': arcNodeResourceIds,
      'clusterName': clusterName,
      'deploymentConfiguration':
          pulumi.Input.mapInputValue<
            DeploymentConfiguration,
            Map<String, dynamic>
          >(deploymentConfiguration, (value) => value.toMap()),
      'deploymentMode': deploymentMode,
      'deploymentSettingsName': ?deploymentSettingsName,
      'operationType': ?operationType,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcNodeResourceIds: pulumi.decodeInput(
        map['arcNodeResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      deploymentConfiguration: pulumi.decodeObjectInput(
        map['deploymentConfiguration'],
        DeploymentConfiguration.fromMap,
      ),
      deploymentMode: pulumi.decodeInput(
        map['deploymentMode'],
        (value) => value,
      ),
      deploymentSettingsName: pulumi.decodeOptionalInput(
        map['deploymentSettingsName'],
        pulumi.decodeString,
      ),
      operationType: pulumi.decodeOptionalInput(
        map['operationType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
