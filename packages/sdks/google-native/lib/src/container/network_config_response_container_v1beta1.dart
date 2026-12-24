// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_network_performance_config_response_container_v1beta1.dart';
import 'default_snat_status_response_container_v1beta1.dart';
import 'dnsconfig_response_container_v1beta1.dart';
import 'gateway_apiconfig_response_container_v1beta1.dart';
import 'service_external_ips_config_response_container_v1beta1.dart';

/// NetworkConfig reports the relative names of network & subnetwork.
class const NetworkConfigResponseContainerV1beta1({
  /// The desired datapath provider for this cluster. By default, uses the IPTables-based kube-proxy implementation.
  required final pulumi.Input<String> datapathProvider,

  /// Whether the cluster disables default in-node sNAT rules. In-node sNAT rules will be disabled when default_snat_status is disabled. When disabled is set to false, default IP masquerade rules will be applied to the nodes to prevent sNAT on cluster internal traffic.
  required final pulumi.Input<DefaultSnatStatusResponseContainerV1beta1>
  defaultSnatStatus,

  /// DNSConfig contains clusterDNS config for this cluster.
  required final pulumi.Input<DNSConfigResponseContainerV1beta1> dnsConfig,

  /// Whether FQDN Network Policy is enabled on this cluster.
  required final pulumi.Input<bool> enableFqdnNetworkPolicy,

  /// Whether Intra-node visibility is enabled for this cluster. This makes same node pod to pod traffic visible for VPC network.
  required final pulumi.Input<bool> enableIntraNodeVisibility,

  /// Whether L4ILB Subsetting is enabled for this cluster.
  required final pulumi.Input<bool> enableL4ilbSubsetting,

  /// Whether multi-networking is enabled for this cluster.
  required final pulumi.Input<bool> enableMultiNetworking,

  /// GatewayAPIConfig contains the desired config of Gateway API on this cluster.
  required final pulumi.Input<GatewayAPIConfigResponseContainerV1beta1>
  gatewayApiConfig,

  /// Specify the details of in-transit encryption.
  required final pulumi.Input<String> inTransitEncryptionConfig,

  /// The relative name of the Google Compute Engine network(https://cloud.google.com/compute/docs/networks-and-firewalls#networks) to which the cluster is connected. Example: projects/my-project/global/networks/my-network
  required final pulumi.Input<String> network,

  /// Network bandwidth tier configuration.
  required final pulumi.Input<
    ClusterNetworkPerformanceConfigResponseContainerV1beta1
  >
  networkPerformanceConfig,

  /// The desired state of IPv6 connectivity to Google Services. By default, no private IPv6 access to or from Google Services (all access will be via IPv4)
  required final pulumi.Input<String> privateIpv6GoogleAccess,

  /// ServiceExternalIPsConfig specifies if services with externalIPs field are blocked or not.
  required final pulumi.Input<ServiceExternalIPsConfigResponseContainerV1beta1>
  serviceExternalIpsConfig,

  /// The relative name of the Google Compute Engine [subnetwork](https://cloud.google.com/compute/docs/vpc) to which the cluster is connected. Example: projects/my-project/regions/us-central1/subnetworks/my-subnet
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datapathProvider': datapathProvider,
      'defaultSnatStatus':
          pulumi.Input.mapInputValue<
            DefaultSnatStatusResponseContainerV1beta1,
            Map<String, dynamic>
          >(defaultSnatStatus, (value) => value.toMap()),
      'dnsConfig':
          pulumi.Input.mapInputValue<
            DNSConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(dnsConfig, (value) => value.toMap()),
      'enableFqdnNetworkPolicy': enableFqdnNetworkPolicy,
      'enableIntraNodeVisibility': enableIntraNodeVisibility,
      'enableL4ilbSubsetting': enableL4ilbSubsetting,
      'enableMultiNetworking': enableMultiNetworking,
      'gatewayApiConfig':
          pulumi.Input.mapInputValue<
            GatewayAPIConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(gatewayApiConfig, (value) => value.toMap()),
      'inTransitEncryptionConfig': inTransitEncryptionConfig,
      'network': network,
      'networkPerformanceConfig':
          pulumi.Input.mapInputValue<
            ClusterNetworkPerformanceConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(networkPerformanceConfig, (value) => value.toMap()),
      'privateIpv6GoogleAccess': privateIpv6GoogleAccess,
      'serviceExternalIpsConfig':
          pulumi.Input.mapInputValue<
            ServiceExternalIPsConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(serviceExternalIpsConfig, (value) => value.toMap()),
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datapathProvider: pulumi.decodeInput(
        map['datapathProvider'],
        pulumi.decodeString,
      ),
      defaultSnatStatus: pulumi.decodeObjectInput(
        map['defaultSnatStatus'],
        DefaultSnatStatusResponseContainerV1beta1.fromMap,
      ),
      dnsConfig: pulumi.decodeObjectInput(
        map['dnsConfig'],
        DNSConfigResponseContainerV1beta1.fromMap,
      ),
      enableFqdnNetworkPolicy: pulumi.decodeInput(
        map['enableFqdnNetworkPolicy'],
        pulumi.decodeBool,
      ),
      enableIntraNodeVisibility: pulumi.decodeInput(
        map['enableIntraNodeVisibility'],
        pulumi.decodeBool,
      ),
      enableL4ilbSubsetting: pulumi.decodeInput(
        map['enableL4ilbSubsetting'],
        pulumi.decodeBool,
      ),
      enableMultiNetworking: pulumi.decodeInput(
        map['enableMultiNetworking'],
        pulumi.decodeBool,
      ),
      gatewayApiConfig: pulumi.decodeObjectInput(
        map['gatewayApiConfig'],
        GatewayAPIConfigResponseContainerV1beta1.fromMap,
      ),
      inTransitEncryptionConfig: pulumi.decodeInput(
        map['inTransitEncryptionConfig'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkPerformanceConfig: pulumi.decodeObjectInput(
        map['networkPerformanceConfig'],
        ClusterNetworkPerformanceConfigResponseContainerV1beta1.fromMap,
      ),
      privateIpv6GoogleAccess: pulumi.decodeInput(
        map['privateIpv6GoogleAccess'],
        pulumi.decodeString,
      ),
      serviceExternalIpsConfig: pulumi.decodeObjectInput(
        map['serviceExternalIpsConfig'],
        ServiceExternalIPsConfigResponseContainerV1beta1.fromMap,
      ),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
