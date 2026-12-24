// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_network_performance_config_container_v1beta1.dart';
import 'default_snat_status_container_v1beta1.dart';
import 'dnsconfig_container_v1beta1.dart';
import 'gateway_apiconfig_container_v1beta1.dart';
import 'network_config_datapath_provider_container_v1beta1.dart';
import 'network_config_in_transit_encryption_config.dart';
import 'network_config_private_ipv6_google_access_container_v1beta1.dart';
import 'service_external_ips_config_container_v1beta1.dart';

/// NetworkConfig reports the relative names of network & subnetwork.
class const NetworkConfigContainerV1beta1({
  /// The desired datapath provider for this cluster. By default, uses the IPTables-based kube-proxy implementation.
  final pulumi.Input<NetworkConfigDatapathProviderContainerV1beta1?>?
  datapathProvider,

  /// Whether the cluster disables default in-node sNAT rules. In-node sNAT rules will be disabled when default_snat_status is disabled. When disabled is set to false, default IP masquerade rules will be applied to the nodes to prevent sNAT on cluster internal traffic.
  final pulumi.Input<DefaultSnatStatusContainerV1beta1?>? defaultSnatStatus,

  /// DNSConfig contains clusterDNS config for this cluster.
  final pulumi.Input<DNSConfigContainerV1beta1?>? dnsConfig,

  /// Whether FQDN Network Policy is enabled on this cluster.
  final pulumi.Input<bool?>? enableFqdnNetworkPolicy,

  /// Whether Intra-node visibility is enabled for this cluster. This makes same node pod to pod traffic visible for VPC network.
  final pulumi.Input<bool?>? enableIntraNodeVisibility,

  /// Whether L4ILB Subsetting is enabled for this cluster.
  final pulumi.Input<bool?>? enableL4ilbSubsetting,

  /// Whether multi-networking is enabled for this cluster.
  final pulumi.Input<bool?>? enableMultiNetworking,

  /// GatewayAPIConfig contains the desired config of Gateway API on this cluster.
  final pulumi.Input<GatewayAPIConfigContainerV1beta1?>? gatewayApiConfig,

  /// Specify the details of in-transit encryption.
  final pulumi.Input<NetworkConfigInTransitEncryptionConfig?>?
  inTransitEncryptionConfig,

  /// Network bandwidth tier configuration.
  final pulumi.Input<ClusterNetworkPerformanceConfigContainerV1beta1?>?
  networkPerformanceConfig,

  /// The desired state of IPv6 connectivity to Google Services. By default, no private IPv6 access to or from Google Services (all access will be via IPv4)
  final pulumi.Input<NetworkConfigPrivateIpv6GoogleAccessContainerV1beta1?>?
  privateIpv6GoogleAccess,

  /// ServiceExternalIPsConfig specifies if services with externalIPs field are blocked or not.
  final pulumi.Input<ServiceExternalIPsConfigContainerV1beta1?>?
  serviceExternalIpsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datapathProvider':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigDatapathProviderContainerV1beta1,
            String
          >(datapathProvider, (value) => value.wireValue),
      'defaultSnatStatus':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultSnatStatusContainerV1beta1,
            Map<String, dynamic>
          >(defaultSnatStatus, (value) => value.toMap()),
      'dnsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DNSConfigContainerV1beta1,
            Map<String, dynamic>
          >(dnsConfig, (value) => value.toMap()),
      'enableFqdnNetworkPolicy': ?enableFqdnNetworkPolicy,
      'enableIntraNodeVisibility': ?enableIntraNodeVisibility,
      'enableL4ilbSubsetting': ?enableL4ilbSubsetting,
      'enableMultiNetworking': ?enableMultiNetworking,
      'gatewayApiConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayAPIConfigContainerV1beta1,
            Map<String, dynamic>
          >(gatewayApiConfig, (value) => value.toMap()),
      'inTransitEncryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigInTransitEncryptionConfig,
            String
          >(inTransitEncryptionConfig, (value) => value.wireValue),
      'networkPerformanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNetworkPerformanceConfigContainerV1beta1,
            Map<String, dynamic>
          >(networkPerformanceConfig, (value) => value.toMap()),
      'privateIpv6GoogleAccess':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigPrivateIpv6GoogleAccessContainerV1beta1,
            String
          >(privateIpv6GoogleAccess, (value) => value.wireValue),
      'serviceExternalIpsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceExternalIPsConfigContainerV1beta1,
            Map<String, dynamic>
          >(serviceExternalIpsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datapathProvider: pulumi.decodeEnumOptionalInput(
        map['datapathProvider'],
        NetworkConfigDatapathProviderContainerV1beta1.fromValue,
      ),
      defaultSnatStatus: pulumi.decodeOptionalObjectInput(
        map['defaultSnatStatus'],
        DefaultSnatStatusContainerV1beta1.fromMap,
      ),
      dnsConfig: pulumi.decodeOptionalObjectInput(
        map['dnsConfig'],
        DNSConfigContainerV1beta1.fromMap,
      ),
      enableFqdnNetworkPolicy: pulumi.decodeOptionalInput(
        map['enableFqdnNetworkPolicy'],
        pulumi.decodeBool,
      ),
      enableIntraNodeVisibility: pulumi.decodeOptionalInput(
        map['enableIntraNodeVisibility'],
        pulumi.decodeBool,
      ),
      enableL4ilbSubsetting: pulumi.decodeOptionalInput(
        map['enableL4ilbSubsetting'],
        pulumi.decodeBool,
      ),
      enableMultiNetworking: pulumi.decodeOptionalInput(
        map['enableMultiNetworking'],
        pulumi.decodeBool,
      ),
      gatewayApiConfig: pulumi.decodeOptionalObjectInput(
        map['gatewayApiConfig'],
        GatewayAPIConfigContainerV1beta1.fromMap,
      ),
      inTransitEncryptionConfig: pulumi.decodeEnumOptionalInput(
        map['inTransitEncryptionConfig'],
        NetworkConfigInTransitEncryptionConfig.fromValue,
      ),
      networkPerformanceConfig: pulumi.decodeOptionalObjectInput(
        map['networkPerformanceConfig'],
        ClusterNetworkPerformanceConfigContainerV1beta1.fromMap,
      ),
      privateIpv6GoogleAccess: pulumi.decodeEnumOptionalInput(
        map['privateIpv6GoogleAccess'],
        NetworkConfigPrivateIpv6GoogleAccessContainerV1beta1.fromValue,
      ),
      serviceExternalIpsConfig: pulumi.decodeOptionalObjectInput(
        map['serviceExternalIpsConfig'],
        ServiceExternalIPsConfigContainerV1beta1.fromMap,
      ),
    );
  }
}
