// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_v3_cluster_setting.dart';
import 'environment_v3_inbound_network_dependency.dart';

/// Input properties used for looking up and filtering EnvironmentV3 resources.
class const EnvironmentV3State({
  /// Should new Private Endpoint Connections be allowed. Defaults to `true`.
  final pulumi.Input<bool?>? allowNewPrivateEndpointConnections,

  /// Zero or more `clusterSetting` blocks as defined below.
  final pulumi.Input<List<EnvironmentV3ClusterSetting>?>? clusterSettings,

  /// This ASEv3 should use dedicated Hosts. Possible values are `2`. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? dedicatedHostCount,

  /// the DNS suffix for this App Service Environment V3.
  final pulumi.Input<String?>? dnsSuffix,

  /// The external inbound IP addresses of the App Service Environment V3.
  final pulumi.Input<List<String>?>? externalInboundIpAddresses,

  /// An `inboundNetworkDependencies` block as defined below.
  final pulumi.Input<List<EnvironmentV3InboundNetworkDependency>?>?
  inboundNetworkDependencies,

  /// The internal inbound IP addresses of the App Service Environment V3.
  final pulumi.Input<List<String>?>? internalInboundIpAddresses,

  /// Specifies which endpoints to serve internally in the Virtual Network for the App Service Environment. Possible values are `None` (for an External VIP Type), and `"Web, Publishing"` (for an Internal VIP Type). Defaults to `None`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? internalLoadBalancingMode,

  /// The number of IP SSL addresses reserved for the App Service Environment V3.
  final pulumi.Input<int?>? ipSslAddressCount,

  /// Outbound addresses of Linux based Apps in this App Service Environment V3
  final pulumi.Input<List<String>?>? linuxOutboundIpAddresses,

  /// The location where the App Service Environment exists.
  final pulumi.Input<String?>? location,

  /// The name of the App Service Environment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Pricing tier for the front end instances.
  final pulumi.Input<String?>? pricingTier,

  /// Whether to enable remote debug. Defaults to `false`.
  final pulumi.Input<bool?>? remoteDebuggingEnabled,

  /// The name of the Resource Group where the App Service Environment exists. Defaults to the Resource Group of the Subnet (specified by `subnetId`). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The ID of the Subnet which the App Service Environment should be connected to. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** a /24 or larger CIDR is required. Once associated with an ASE, this size cannot be changed.
  ///
  /// &gt; **Note:** This Subnet requires a delegation to `Microsoft.Web/hostingEnvironments` as detailed in the example above.
  final pulumi.Input<String?>? subnetId,

  /// A mapping of tags to assign to the resource.
  ///
  /// &gt; **Note:** The underlying API does not currently support changing Tags on this resource. Making changes in the portal for tags will cause Terraform to detect a change that will force a recreation of the ASEV3 unless `ignoreChanges` lifecycle meta-argument is used.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Outbound addresses of Windows based Apps in this App Service Environment V3.
  final pulumi.Input<List<String>?>? windowsOutboundIpAddresses,

  /// Set to `true` to deploy the ASEv3 with availability zones supported. Zonal ASEs can be deployed in some regions, you can refer to [Availability Zone support for App Service Environments](https://docs.microsoft.com/azure/app-service/environment/zone-redundancy). You can only set either `dedicatedHostCount` or `zoneRedundant` but not both. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Setting this value will provision 2 Physical Hosts for your App Service Environment V3, this is done at additional cost, please be aware of the pricing commitment in the [General Availability Notes](https://techcommunity.microsoft.com/t5/apps-on-azure/announcing-app-service-environment-v3-ga/ba-p/2517990)
  final pulumi.Input<bool?>? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNewPrivateEndpointConnections': ?allowNewPrivateEndpointConnections,
      'clusterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentV3ClusterSetting>,
            List<Map<String, dynamic>>
          >(
            clusterSettings,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentV3ClusterSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dedicatedHostCount': ?dedicatedHostCount,
      'dnsSuffix': ?dnsSuffix,
      'externalInboundIpAddresses': ?externalInboundIpAddresses,
      'inboundNetworkDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentV3InboundNetworkDependency>,
            List<Map<String, dynamic>>
          >(
            inboundNetworkDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentV3InboundNetworkDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      allowNewPrivateEndpointConnections: pulumi.decodeOptionalInput(
        map['allowNewPrivateEndpointConnections'],
        pulumi.decodeBool,
      ),
      clusterSettings: pulumi.decodeOptionalInput(
        map['clusterSettings'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentV3ClusterSetting.fromMap),
      ),
      dedicatedHostCount: pulumi.decodeOptionalInput(
        map['dedicatedHostCount'],
        pulumi.decodeInt,
      ),
      dnsSuffix: pulumi.decodeOptionalInput(
        map['dnsSuffix'],
        pulumi.decodeString,
      ),
      externalInboundIpAddresses: pulumi.decodeOptionalInput(
        map['externalInboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inboundNetworkDependencies: pulumi.decodeOptionalInput(
        map['inboundNetworkDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentV3InboundNetworkDependency.fromMap,
        ),
      ),
      internalInboundIpAddresses: pulumi.decodeOptionalInput(
        map['internalInboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      internalLoadBalancingMode: pulumi.decodeOptionalInput(
        map['internalLoadBalancingMode'],
        pulumi.decodeString,
      ),
      ipSslAddressCount: pulumi.decodeOptionalInput(
        map['ipSslAddressCount'],
        pulumi.decodeInt,
      ),
      linuxOutboundIpAddresses: pulumi.decodeOptionalInput(
        map['linuxOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pricingTier: pulumi.decodeOptionalInput(
        map['pricingTier'],
        pulumi.decodeString,
      ),
      remoteDebuggingEnabled: pulumi.decodeOptionalInput(
        map['remoteDebuggingEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      windowsOutboundIpAddresses: pulumi.decodeOptionalInput(
        map['windowsOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zoneRedundant: pulumi.decodeOptionalInput(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
