// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_gateway_bgp_settings.dart';
import 'virtual_network_gateway_custom_route.dart';
import 'virtual_network_gateway_ip_configuration.dart';
import 'virtual_network_gateway_policy_group.dart';
import 'virtual_network_gateway_vpn_client_configuration.dart';

/// {@template pulumi_network_virtual_network_gateway_virtual_network_gateway_args_doc}
/// The set of arguments for VirtualNetworkGateway.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_gateway_virtual_network_gateway_args_doc}
class const VirtualNetworkGatewayArgs({
  /// If `true`, an active-active Virtual Network Gateway will be created. An active-active gateway requires a `HighPerformance` or an `UltraPerformance` SKU. If `false`, an active-standby gateway will be created. Defaults to `false`.
  final pulumi.Input<bool?>? activeActive,

  /// If `true`, BGP (Border Gateway Protocol) will be enabled for this Virtual Network Gateway. Defaults to `false`.
  final pulumi.Input<bool?>? bgpEnabled,

  /// Is BGP Route Translation for NAT enabled? Defaults to `false`.
  final pulumi.Input<bool?>? bgpRouteTranslationForNatEnabled,

  /// A `bgpSettings` block which is documented below. In this block the BGP specific settings can be defined.
  final pulumi.Input<VirtualNetworkGatewayBgpSettings?>? bgpSettings,

  /// A `customRoute` block as defined below. Specifies a custom routes address space for a virtual network gateway and a VpnClient.
  final pulumi.Input<VirtualNetworkGatewayCustomRoute?>? customRoute,

  /// The ID of the local network gateway through which outbound Internet traffic from the virtual network in which the gateway is created will be routed (*forced tunnelling*). Refer to the [Azure documentation on forced tunnelling](https://docs.microsoft.com/azure/vpn-gateway/vpn-gateway-forced-tunneling-rm). If not specified, forced tunnelling is disabled.
  final pulumi.Input<String?>? defaultLocalNetworkGatewayId,

  /// Is DNS forwarding enabled?
  final pulumi.Input<bool?>? dnsForwardingEnabled,

  /// Specifies the Edge Zone within the Azure Region where this Virtual Network Gateway should exist. Changing this forces a new Virtual Network Gateway to be created.
  final pulumi.Input<String?>? edgeZone,
  final pulumi.Input<bool?>? enableBgp,

  /// The Generation of the Virtual Network gateway. Possible values include `Generation1`, `Generation2` or `None`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The available values depend on the `type` and `sku` arguments - where `Generation2` is only value for a `sku` larger than `VpnGw2` or `VpnGw2AZ`.
  final pulumi.Input<String?>? generation,

  /// One or more (up to 3) `ipConfiguration` blocks documented below. Changing this forces a new resource to be created. An active-standby gateway requires exactly one `ipConfiguration` block, an active-active gateway requires exactly two `ipConfiguration` blocks whereas an active-active zone redundant gateway with P2S configuration requires exactly three `ipConfiguration` blocks.
  required final pulumi.Input<List<VirtualNetworkGatewayIpConfiguration>>
  ipConfigurations,

  /// Is IP Sec Replay Protection enabled? Defaults to `true`.
  final pulumi.Input<bool?>? ipSecReplayProtectionEnabled,

  /// The location/region where the Virtual Network Gateway is located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The maximum scale unit for the Virtual Network Gateway, possible values are `1` through `40`.
  ///
  /// &gt; **Note:** `maximumScaleUnit` is only supported for the `ErGwScale` SKU.
  final pulumi.Input<int?>? maximumScaleUnit,

  /// The minimum scale unit for the Virtual Network Gateway, possible values are `1` through `40`.
  ///
  /// &gt; **Note:** `minimumScaleUnit` is only supported for the `ErGwScale` SKU.
  ///
  /// &gt; **Note:** To configure a `fixed-size` gateway, set `minimumScaleUnit` and `maximumScaleUnit` to the same value. To enable `autoscaling`, set `minimumScaleUnit` to `2` or higher and `maximumScaleUnit` up to `40`. When `maximumScaleUnit` is set to `1`, `minimumScaleUnit` must also be set to `1`.
  ///
  /// &gt; **Note:** Changing the `sku` between an availability-zone SKU (`ErGwScale`, `ErGw1AZ`, `ErGw2AZ`, `ErGw3AZ`) and a non-availability-zone SKU (`Standard`, `HighPerformance`, `UltraPerformance`) forces a new resource to be created.
  final pulumi.Input<int?>? minimumScaleUnit,

  /// The name of the Virtual Network Gateway. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `policyGroup` blocks as defined below.
  final pulumi.Input<List<VirtualNetworkGatewayPolicyGroup>?>? policyGroups,

  /// Should private IP be enabled on this gateway for connections? Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? privateIpAddressEnabled,

  /// Is remote vnet traffic that is used to configure this gateway to accept traffic from other Azure Virtual Networks enabled? Defaults to `false`.
  final pulumi.Input<bool?>? remoteVnetTrafficEnabled,

  /// The name of the resource group in which to create the Virtual Network Gateway. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Configuration of the size and capacity of the virtual network gateway. Valid options are `Basic`, `Standard`, `HighPerformance`, `UltraPerformance`, `ErGwScale`, `ErGw1AZ`, `ErGw2AZ`, `ErGw3AZ`, `VpnGw1`, `VpnGw2`, `VpnGw3`, `VpnGw4`,`VpnGw5`, `VpnGw1AZ`, `VpnGw2AZ`, `VpnGw3AZ`,`VpnGw4AZ` and `VpnGw5AZ` and depend on the `type`, `vpnType` and `generation` arguments. A `PolicyBased` gateway only supports the `Basic` SKU. Further, the `UltraPerformance` and `ErGwScale` SKU is only supported by an `ExpressRoute` gateway.
  ///
  /// &gt; **Note:** To build a UltraPerformance ExpressRoute Virtual Network gateway, the associated Public IP needs to be SKU "Basic" not "Standard"
  ///
  /// &gt; **Note:** Not all SKUs (e.g. `ErGw1AZ`) are available in all regions. If you see `StatusCode=400 -- Original Error: Code="InvalidGatewaySkuSpecifiedForGatewayDeploymentType"` please try another region.
  required final pulumi.Input<String> sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the Virtual Network Gateway. Valid options are `Vpn` or `ExpressRoute`. Changing the type forces a new resource to be created.
  required final pulumi.Input<String> type,

  /// Is remote vnet traffic that is used to configure this gateway to accept traffic from remote Virtual WAN networks enabled? Defaults to `false`.
  final pulumi.Input<bool?>? virtualWanTrafficEnabled,

  /// A `vpnClientConfiguration` block which is documented below. In this block the Virtual Network Gateway can be configured to accept IPSec point-to-site connections.
  final pulumi.Input<VirtualNetworkGatewayVpnClientConfiguration?>?
  vpnClientConfiguration,

  /// The routing type of the Virtual Network Gateway. Valid options are `RouteBased` or `PolicyBased`. Defaults to `RouteBased`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vpnType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeActive': ?activeActive,
      'bgpEnabled': ?bgpEnabled,
      'bgpRouteTranslationForNatEnabled': ?bgpRouteTranslationForNatEnabled,
      'bgpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayBgpSettings,
            Map<String, dynamic>
          >(bgpSettings, (value) => value.toMap()),
      'customRoute':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayCustomRoute,
            Map<String, dynamic>
          >(customRoute, (value) => value.toMap()),
      'defaultLocalNetworkGatewayId': ?defaultLocalNetworkGatewayId,
      'dnsForwardingEnabled': ?dnsForwardingEnabled,
      'edgeZone': ?edgeZone,
      'enableBgp': ?enableBgp,
      'generation': ?generation,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<VirtualNetworkGatewayIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipSecReplayProtectionEnabled': ?ipSecReplayProtectionEnabled,
      'location': ?location,
      'maximumScaleUnit': ?maximumScaleUnit,
      'minimumScaleUnit': ?minimumScaleUnit,
      'name': ?name,
      'policyGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayPolicyGroup>,
            List<Map<String, dynamic>>
          >(
            policyGroups,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayPolicyGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateIpAddressEnabled': ?privateIpAddressEnabled,
      'remoteVnetTrafficEnabled': ?remoteVnetTrafficEnabled,
      'resourceGroupName': resourceGroupName,
      'sku': sku,
      'tags': ?tags,
      'type': type,
      'virtualWanTrafficEnabled': ?virtualWanTrafficEnabled,
      'vpnClientConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayVpnClientConfiguration,
            Map<String, dynamic>
          >(vpnClientConfiguration, (value) => value.toMap()),
      'vpnType': ?vpnType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeActive: pulumi.decodeOptionalInput(
        map['activeActive'],
        pulumi.decodeBool,
      ),
      bgpEnabled: pulumi.decodeOptionalInput(
        map['bgpEnabled'],
        pulumi.decodeBool,
      ),
      bgpRouteTranslationForNatEnabled: pulumi.decodeOptionalInput(
        map['bgpRouteTranslationForNatEnabled'],
        pulumi.decodeBool,
      ),
      bgpSettings: pulumi.decodeOptionalObjectInput(
        map['bgpSettings'],
        VirtualNetworkGatewayBgpSettings.fromMap,
      ),
      customRoute: pulumi.decodeOptionalObjectInput(
        map['customRoute'],
        VirtualNetworkGatewayCustomRoute.fromMap,
      ),
      defaultLocalNetworkGatewayId: pulumi.decodeOptionalInput(
        map['defaultLocalNetworkGatewayId'],
        pulumi.decodeString,
      ),
      dnsForwardingEnabled: pulumi.decodeOptionalInput(
        map['dnsForwardingEnabled'],
        pulumi.decodeBool,
      ),
      edgeZone: pulumi.decodeOptionalInput(
        map['edgeZone'],
        pulumi.decodeString,
      ),
      enableBgp: pulumi.decodeOptionalInput(
        map['enableBgp'],
        pulumi.decodeBool,
      ),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayIpConfiguration.fromMap,
        ),
      ),
      ipSecReplayProtectionEnabled: pulumi.decodeOptionalInput(
        map['ipSecReplayProtectionEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumScaleUnit: pulumi.decodeOptionalInput(
        map['maximumScaleUnit'],
        pulumi.decodeInt,
      ),
      minimumScaleUnit: pulumi.decodeOptionalInput(
        map['minimumScaleUnit'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyGroups: pulumi.decodeOptionalInput(
        map['policyGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayPolicyGroup.fromMap,
        ),
      ),
      privateIpAddressEnabled: pulumi.decodeOptionalInput(
        map['privateIpAddressEnabled'],
        pulumi.decodeBool,
      ),
      remoteVnetTrafficEnabled: pulumi.decodeOptionalInput(
        map['remoteVnetTrafficEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualWanTrafficEnabled: pulumi.decodeOptionalInput(
        map['virtualWanTrafficEnabled'],
        pulumi.decodeBool,
      ),
      vpnClientConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpnClientConfiguration'],
        VirtualNetworkGatewayVpnClientConfiguration.fromMap,
      ),
      vpnType: pulumi.decodeOptionalInput(map['vpnType'], pulumi.decodeString),
    );
  }
}
