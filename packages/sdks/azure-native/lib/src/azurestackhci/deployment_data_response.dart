// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_cluster_response.dart';
import 'deployment_security_settings_response.dart';
import 'ece_deployment_secrets_response.dart';
import 'host_network_response.dart';
import 'infrastructure_network_response.dart';
import 'observability_response.dart';
import 'optional_services_response.dart';
import 'physical_nodes_response.dart';
import 'sdn_integration_response.dart';
import 'storage_response.dart';

/// The Deployment data of AzureStackHCI Cluster.
class const DeploymentDataResponse({
  /// The path to the Active Directory Organizational Unit container object prepared for the deployment.
  final pulumi.Input<String?>? adouPath,

  /// Observability config to deploy AzureStackHCI Cluster.
  final pulumi.Input<DeploymentClusterResponse?>? cluster,

  /// FQDN to deploy cluster
  final pulumi.Input<String?>? domainFqdn,

  /// HostNetwork config to deploy AzureStackHCI Cluster.
  final pulumi.Input<HostNetworkResponse?>? hostNetwork,

  /// InfrastructureNetwork config to deploy AzureStackHCI Cluster.
  final pulumi.Input<List<InfrastructureNetworkResponse>?>?
  infrastructureNetwork,

  /// naming prefix to deploy cluster.
  final pulumi.Input<String?>? namingPrefix,

  /// Observability config to deploy AzureStackHCI Cluster.
  final pulumi.Input<ObservabilityResponse?>? observability,

  /// OptionalServices config to deploy AzureStackHCI Cluster.
  final pulumi.Input<OptionalServicesResponse?>? optionalServices,

  /// list of physical nodes config to deploy AzureStackHCI Cluster.
  final pulumi.Input<List<PhysicalNodesResponse>?>? physicalNodes,

  /// SDN Integration config to deploy AzureStackHCI Cluster.
  final pulumi.Input<SdnIntegrationResponse?>? sdnIntegration,

  /// secrets used for cloud deployment.
  final pulumi.Input<List<EceDeploymentSecretsResponse>?>? secrets,

  /// Azure keyvault endpoint. This property is deprecated from 2023-12-01-preview. Please use secrets property instead.
  final pulumi.Input<String?>? secretsLocation,

  /// SecuritySettings to deploy AzureStackHCI Cluster.
  final pulumi.Input<DeploymentSecuritySettingsResponse?>? securitySettings,

  /// Storage config to deploy AzureStackHCI Cluster.
  final pulumi.Input<StorageResponse?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adouPath': ?adouPath,
      'cluster':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentClusterResponse,
            Map<String, dynamic>
          >(cluster, (value) => value.toMap()),
      'domainFqdn': ?domainFqdn,
      'hostNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            HostNetworkResponse,
            Map<String, dynamic>
          >(hostNetwork, (value) => value.toMap()),
      'infrastructureNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            List<InfrastructureNetworkResponse>,
            List<Map<String, dynamic>>
          >(
            infrastructureNetwork,
            (value) =>
                pulumi.Input.encodeList<
                  InfrastructureNetworkResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'namingPrefix': ?namingPrefix,
      'observability':
          ?pulumi.Input.mapOptionalInputValue<
            ObservabilityResponse,
            Map<String, dynamic>
          >(observability, (value) => value.toMap()),
      'optionalServices':
          ?pulumi.Input.mapOptionalInputValue<
            OptionalServicesResponse,
            Map<String, dynamic>
          >(optionalServices, (value) => value.toMap()),
      'physicalNodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PhysicalNodesResponse>,
            List<Map<String, dynamic>>
          >(
            physicalNodes,
            (value) =>
                pulumi.Input.encodeList<
                  PhysicalNodesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sdnIntegration':
          ?pulumi.Input.mapOptionalInputValue<
            SdnIntegrationResponse,
            Map<String, dynamic>
          >(sdnIntegration, (value) => value.toMap()),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<EceDeploymentSecretsResponse>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  EceDeploymentSecretsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretsLocation': ?secretsLocation,
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentSecuritySettingsResponse,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            StorageResponse,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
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
        DeploymentClusterResponse.fromMap,
      ),
      domainFqdn: pulumi.decodeOptionalInput(
        map['domainFqdn'],
        pulumi.decodeString,
      ),
      hostNetwork: pulumi.decodeOptionalObjectInput(
        map['hostNetwork'],
        HostNetworkResponse.fromMap,
      ),
      infrastructureNetwork: pulumi.decodeOptionalInput(
        map['infrastructureNetwork'],
        (value) => pulumi.decodeObjectList(
          value,
          InfrastructureNetworkResponse.fromMap,
        ),
      ),
      namingPrefix: pulumi.decodeOptionalInput(
        map['namingPrefix'],
        pulumi.decodeString,
      ),
      observability: pulumi.decodeOptionalObjectInput(
        map['observability'],
        ObservabilityResponse.fromMap,
      ),
      optionalServices: pulumi.decodeOptionalObjectInput(
        map['optionalServices'],
        OptionalServicesResponse.fromMap,
      ),
      physicalNodes: pulumi.decodeOptionalInput(
        map['physicalNodes'],
        (value) =>
            pulumi.decodeObjectList(value, PhysicalNodesResponse.fromMap),
      ),
      sdnIntegration: pulumi.decodeOptionalObjectInput(
        map['sdnIntegration'],
        SdnIntegrationResponse.fromMap,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          EceDeploymentSecretsResponse.fromMap,
        ),
      ),
      secretsLocation: pulumi.decodeOptionalInput(
        map['secretsLocation'],
        pulumi.decodeString,
      ),
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        DeploymentSecuritySettingsResponse.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        StorageResponse.fromMap,
      ),
    );
  }
}
