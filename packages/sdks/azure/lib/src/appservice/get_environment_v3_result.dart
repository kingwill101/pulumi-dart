// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_v3_cluster_setting.dart';
import 'get_environment_v3_inbound_network_dependency.dart';

/// Result data returned by getEnvironmentV3.
class const GetEnvironmentV3Result({
  /// Are new Private Endpoint Connections allowed.
  final bool? allowNewPrivateEndpointConnections,

  /// A `clusterSetting` block as defined below.
  final List<GetEnvironmentV3ClusterSetting>? clusterSettings,

  /// The number of Dedicated Hosts used by this ASEv3.
  final int? dedicatedHostCount,

  /// the DNS suffix for this App Service Environment V3.
  final String? dnsSuffix,

  /// The external inbound IP addresses of the App Service Environment V3.
  final List<String>? externalInboundIpAddresses,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An Inbound Network Dependencies block as defined below.
  final List<GetEnvironmentV3InboundNetworkDependency>?
  inboundNetworkDependencies,

  /// The internal inbound IP addresses of the App Service Environment V3.
  final List<String>? internalInboundIpAddresses,

  /// The Internal Load Balancing Mode of this ASEv3.
  final String? internalLoadBalancingMode,

  /// The number of IP SSL addresses reserved for the App Service Environment V3.
  final int? ipSslAddressCount,

  /// The list of Outbound IP Addresses of Linux based Apps in this App Service Environment V3.
  final List<String>? linuxOutboundIpAddresses,

  /// The location where the App Service Environment exists.
  final String? location,

  /// The name of the Cluster Setting.
  final String? name,

  /// Pricing tier for the front end instances.
  final String? pricingTier,
  final bool? remoteDebuggingEnabled,
  final String? resourceGroupName,

  /// The ID of the v3 App Service Environment Subnet.
  final String? subnetId,

  /// A mapping of tags assigned to the v3 App Service Environment.
  final Map<String, String>? tags,

  /// Outbound addresses of Windows based Apps in this App Service Environment V3.
  final List<String>? windowsOutboundIpAddresses,
  final bool? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNewPrivateEndpointConnections': ?allowNewPrivateEndpointConnections,
      'clusterSettings': ?switch (clusterSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEnvironmentV3ClusterSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dedicatedHostCount': ?dedicatedHostCount,
      'dnsSuffix': ?dnsSuffix,
      'externalInboundIpAddresses': ?externalInboundIpAddresses,
      'id': ?id,
      'inboundNetworkDependencies': ?switch (inboundNetworkDependencies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEnvironmentV3InboundNetworkDependency,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'internalInboundIpAddresses': ?internalInboundIpAddresses,
      'internalLoadBalancingMode': ?internalLoadBalancingMode,
      'ipSslAddressCount': ?ipSslAddressCount,
      'linuxOutboundIpAddresses': ?linuxOutboundIpAddresses,
      'location': ?location,
      'name': ?name,
      'pricingTier': ?pricingTier,
      'remoteDebuggingEnabled': ?remoteDebuggingEnabled,
      'resourceGroupName': ?resourceGroupName,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'windowsOutboundIpAddresses': ?windowsOutboundIpAddresses,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNewPrivateEndpointConnections: pulumi.decodeOptional(
        map['allowNewPrivateEndpointConnections'],
        pulumi.decodeBool,
      ),
      clusterSettings: pulumi.decodeOptional(
        map['clusterSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentV3ClusterSetting.fromMap,
        ),
      ),
      dedicatedHostCount: pulumi.decodeOptional(
        map['dedicatedHostCount'],
        pulumi.decodeInt,
      ),
      dnsSuffix: pulumi.decodeOptional(map['dnsSuffix'], pulumi.decodeString),
      externalInboundIpAddresses: pulumi.decodeOptional(
        map['externalInboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inboundNetworkDependencies: pulumi.decodeOptional(
        map['inboundNetworkDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentV3InboundNetworkDependency.fromMap,
        ),
      ),
      internalInboundIpAddresses: pulumi.decodeOptional(
        map['internalInboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      internalLoadBalancingMode: pulumi.decodeOptional(
        map['internalLoadBalancingMode'],
        pulumi.decodeString,
      ),
      ipSslAddressCount: pulumi.decodeOptional(
        map['ipSslAddressCount'],
        pulumi.decodeInt,
      ),
      linuxOutboundIpAddresses: pulumi.decodeOptional(
        map['linuxOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pricingTier: pulumi.decodeOptional(
        map['pricingTier'],
        pulumi.decodeString,
      ),
      remoteDebuggingEnabled: pulumi.decodeOptional(
        map['remoteDebuggingEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      windowsOutboundIpAddresses: pulumi.decodeOptional(
        map['windowsOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
