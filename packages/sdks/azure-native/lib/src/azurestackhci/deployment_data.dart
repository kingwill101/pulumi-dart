// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_cluster.dart';
import 'deployment_security_settings.dart';
import 'ece_deployment_secrets.dart';
import 'host_network.dart';
import 'infrastructure_network.dart';
import 'observability.dart';
import 'optional_services.dart';
import 'physical_nodes.dart';
import 'sdn_integration.dart';
import 'storage.dart';

/// The Deployment data of AzureStackHCI Cluster.
class const DeploymentData({
  /// The path to the Active Directory Organizational Unit container object prepared for the deployment.
  final pulumi.Input<String?>? adouPath,

  /// Observability config to deploy AzureStackHCI Cluster.
  final pulumi.Input<DeploymentCluster?>? cluster,

  /// FQDN to deploy cluster
  final pulumi.Input<String?>? domainFqdn,

  /// HostNetwork config to deploy AzureStackHCI Cluster.
  final pulumi.Input<HostNetwork?>? hostNetwork,

  /// InfrastructureNetwork config to deploy AzureStackHCI Cluster.
  final pulumi.Input<List<InfrastructureNetwork>?>? infrastructureNetwork,

  /// naming prefix to deploy cluster.
  final pulumi.Input<String?>? namingPrefix,

  /// Observability config to deploy AzureStackHCI Cluster.
  final pulumi.Input<Observability?>? observability,

  /// OptionalServices config to deploy AzureStackHCI Cluster.
  final pulumi.Input<OptionalServices?>? optionalServices,

  /// list of physical nodes config to deploy AzureStackHCI Cluster.
  final pulumi.Input<List<PhysicalNodes>?>? physicalNodes,

  /// SDN Integration config to deploy AzureStackHCI Cluster.
  final pulumi.Input<SdnIntegration?>? sdnIntegration,

  /// secrets used for cloud deployment.
  final pulumi.Input<List<EceDeploymentSecrets>?>? secrets,

  /// Azure keyvault endpoint. This property is deprecated from 2023-12-01-preview. Please use secrets property instead.
  final pulumi.Input<String?>? secretsLocation,

  /// SecuritySettings to deploy AzureStackHCI Cluster.
  final pulumi.Input<DeploymentSecuritySettings?>? securitySettings,

  /// Storage config to deploy AzureStackHCI Cluster.
  final pulumi.Input<Storage?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adouPath': ?adouPath,
      'cluster':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentCluster,
            Map<String, dynamic>
          >(cluster, (value) => value.toMap()),
      'domainFqdn': ?domainFqdn,
      'hostNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            HostNetwork,
            Map<String, dynamic>
          >(hostNetwork, (value) => value.toMap()),
      'infrastructureNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            List<InfrastructureNetwork>,
            List<Map<String, dynamic>>
          >(
            infrastructureNetwork,
            (value) =>
                pulumi.Input.encodeList<
                  InfrastructureNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'namingPrefix': ?namingPrefix,
      'observability':
          ?pulumi.Input.mapOptionalInputValue<
            Observability,
            Map<String, dynamic>
          >(observability, (value) => value.toMap()),
      'optionalServices':
          ?pulumi.Input.mapOptionalInputValue<
            OptionalServices,
            Map<String, dynamic>
          >(optionalServices, (value) => value.toMap()),
      'physicalNodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PhysicalNodes>,
            List<Map<String, dynamic>>
          >(
            physicalNodes,
            (value) =>
                pulumi.Input.encodeList<PhysicalNodes, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sdnIntegration':
          ?pulumi.Input.mapOptionalInputValue<
            SdnIntegration,
            Map<String, dynamic>
          >(sdnIntegration, (value) => value.toMap()),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<EceDeploymentSecrets>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  EceDeploymentSecrets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretsLocation': ?secretsLocation,
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSecuritySettings,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<Storage, Map<String, dynamic>>(
            storage,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adouPath: pulumi.decodeOptionalInput(
        map['adouPath'],
        pulumi.decodeString,
      ),
      cluster: pulumi.decodeOptionalObjectInput(
        map['cluster'],
        DeploymentCluster.fromMap,
      ),
      domainFqdn: pulumi.decodeOptionalInput(
        map['domainFqdn'],
        pulumi.decodeString,
      ),
      hostNetwork: pulumi.decodeOptionalObjectInput(
        map['hostNetwork'],
        HostNetwork.fromMap,
      ),
      infrastructureNetwork: pulumi.decodeOptionalInput(
        map['infrastructureNetwork'],
        (value) =>
            pulumi.decodeObjectList(value, InfrastructureNetwork.fromMap),
      ),
      namingPrefix: pulumi.decodeOptionalInput(
        map['namingPrefix'],
        pulumi.decodeString,
      ),
      observability: pulumi.decodeOptionalObjectInput(
        map['observability'],
        Observability.fromMap,
      ),
      optionalServices: pulumi.decodeOptionalObjectInput(
        map['optionalServices'],
        OptionalServices.fromMap,
      ),
      physicalNodes: pulumi.decodeOptionalInput(
        map['physicalNodes'],
        (value) => pulumi.decodeObjectList(value, PhysicalNodes.fromMap),
      ),
      sdnIntegration: pulumi.decodeOptionalObjectInput(
        map['sdnIntegration'],
        SdnIntegration.fromMap,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, EceDeploymentSecrets.fromMap),
      ),
      secretsLocation: pulumi.decodeOptionalInput(
        map['secretsLocation'],
        pulumi.decodeString,
      ),
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        DeploymentSecuritySettings.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        Storage.fromMap,
      ),
    );
  }
}
