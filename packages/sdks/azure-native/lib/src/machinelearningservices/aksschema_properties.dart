// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aks_networking_configuration.dart';
import 'ssl_configuration.dart';

/// AKS properties
class AKSSchemaProperties {
  /// Number of agents
  final pulumi.Input<int?>? agentCount;

  /// Agent virtual machine size
  final pulumi.Input<String?>? agentVmSize;

  /// AKS networking configuration for vnet
  final pulumi.Input<AksNetworkingConfiguration?>? aksNetworkingConfiguration;

  /// Cluster full qualified domain name
  final pulumi.Input<String?>? clusterFqdn;

  /// Intended usage of the cluster
  final pulumi.Input<dynamic>? clusterPurpose;

  /// Load Balancer Subnet
  final pulumi.Input<String?>? loadBalancerSubnet;

  /// Load Balancer Type
  final pulumi.Input<dynamic>? loadBalancerType;

  /// SSL configuration
  final pulumi.Input<SslConfiguration?>? sslConfiguration;

  /// Creates a new [AKSSchemaProperties].
  /// [agentCount] Number of agents
  /// [agentVmSize] Agent virtual machine size
  /// [aksNetworkingConfiguration] AKS networking configuration for vnet
  /// [clusterFqdn] Cluster full qualified domain name
  /// [clusterPurpose] Intended usage of the cluster
  /// [loadBalancerSubnet] Load Balancer Subnet
  /// [loadBalancerType] Load Balancer Type
  /// [sslConfiguration] SSL configuration
  new({
    this.agentCount,
    this.agentVmSize,
    this.aksNetworkingConfiguration,
    this.clusterFqdn,
    pulumi.Input<dynamic>? clusterPurpose,
    this.loadBalancerSubnet,
    pulumi.Input<dynamic>? loadBalancerType,
    this.sslConfiguration,
  }) : clusterPurpose = clusterPurpose ?? pulumi.Input.fromValue('FastProd'),
       loadBalancerType =
           loadBalancerType ?? pulumi.Input.fromValue('PublicIp');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentCount': ?agentCount,
      'agentVmSize': ?agentVmSize,
      'aksNetworkingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AksNetworkingConfiguration,
            Map<String, dynamic>
          >(aksNetworkingConfiguration, (value) => value.toMap()),
      'clusterFqdn': ?clusterFqdn,
      'clusterPurpose': ?clusterPurpose,
      'loadBalancerSubnet': ?loadBalancerSubnet,
      'loadBalancerType': ?loadBalancerType,
      'sslConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SslConfiguration,
            Map<String, dynamic>
          >(sslConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentCount: pulumi.decodeOptionalInput(
        map['agentCount'],
        pulumi.decodeInt,
      ),
      agentVmSize: pulumi.decodeOptionalInput(
        map['agentVmSize'],
        pulumi.decodeString,
      ),
      aksNetworkingConfiguration: pulumi.decodeOptionalObjectInput(
        map['aksNetworkingConfiguration'],
        AksNetworkingConfiguration.fromMap,
      ),
      clusterFqdn: pulumi.decodeOptionalInput(
        map['clusterFqdn'],
        pulumi.decodeString,
      ),
      clusterPurpose: pulumi.decodeOptionalInput(
        map['clusterPurpose'],
        (value) => value,
      ),
      loadBalancerSubnet: pulumi.decodeOptionalInput(
        map['loadBalancerSubnet'],
        pulumi.decodeString,
      ),
      loadBalancerType: pulumi.decodeOptionalInput(
        map['loadBalancerType'],
        (value) => value,
      ),
      sslConfiguration: pulumi.decodeOptionalObjectInput(
        map['sslConfiguration'],
        SslConfiguration.fromMap,
      ),
    );
  }
}
