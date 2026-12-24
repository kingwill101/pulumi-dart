// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space_response.dart';
import 'bgp_settings_response.dart';
import 'extended_location_response.dart';
import 'managed_service_identity_response.dart';
import 'sub_resource_response.dart';
import 'virtual_network_gateway_auto_scale_configuration_response.dart';
import 'virtual_network_gateway_ipconfiguration_response.dart';
import 'virtual_network_gateway_nat_rule_response.dart';
import 'virtual_network_gateway_policy_group_response.dart';
import 'virtual_network_gateway_sku_response.dart';
import 'vpn_client_configuration_response.dart';

/// A common class for general resource information.
class const VirtualNetworkGatewayResponse({
  /// ActiveActive flag.
  final pulumi.Input<bool?>? activeActive,

  /// Property to indicate if the Express Route Gateway serves traffic when there are multiple Express Route Gateways in the vnet
  final pulumi.Input<String?>? adminState,

  /// Configure this gateway to accept traffic from other Azure Virtual Networks. This configuration does not support connectivity to Azure Virtual WAN.
  final pulumi.Input<bool?>? allowRemoteVnetTraffic,

  /// Configures this gateway to accept traffic from remote Virtual WAN networks.
  final pulumi.Input<bool?>? allowVirtualWanTraffic,

  /// Autoscale configuration for virutal network gateway
  final pulumi.Input<VirtualNetworkGatewayAutoScaleConfigurationResponse?>?
  autoScaleConfiguration,

  /// Virtual network gateway's BGP speaker settings.
  final pulumi.Input<BgpSettingsResponse?>? bgpSettings,

  /// The reference to the address space resource which represents the custom routes address space specified by the customer for virtual network gateway and VpnClient.
  final pulumi.Input<AddressSpaceResponse?>? customRoutes,

  /// disableIPSecReplayProtection flag.
  final pulumi.Input<bool?>? disableIPSecReplayProtection,

  /// Whether BGP is enabled for this virtual network gateway or not.
  final pulumi.Input<bool?>? enableBgp,

  /// EnableBgpRouteTranslationForNat flag.
  final pulumi.Input<bool?>? enableBgpRouteTranslationForNat,

  /// Whether dns forwarding is enabled or not.
  final pulumi.Input<bool?>? enableDnsForwarding,

  /// Whether private IP needs to be enabled on this gateway for connections or not.
  final pulumi.Input<bool?>? enablePrivateIpAddress,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The extended location of type local virtual network gateway.
  final pulumi.Input<ExtendedLocationResponse?>? extendedLocation,

  /// The reference to the LocalNetworkGateway resource which represents local network site having default routes. Assign Null value in case of removing existing default site setting.
  final pulumi.Input<SubResourceResponse?>? gatewayDefaultSite,

  /// The type of this virtual network gateway.
  final pulumi.Input<String?>? gatewayType,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The identity of the virtual network gateway, if configured.
  final pulumi.Input<ManagedServiceIdentityResponse?>? identity,

  /// The IP address allocated by the gateway to which dns requests can be sent.
  required final pulumi.Input<String> inboundDnsForwardingEndpoint,

  /// IP configurations for virtual network gateway.
  final pulumi.Input<List<VirtualNetworkGatewayIPConfigurationResponse>?>?
  ipConfigurations,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// NatRules for virtual network gateway.
  final pulumi.Input<List<VirtualNetworkGatewayNatRuleResponse>?>? natRules,

  /// The provisioning state of the virtual network gateway resource.
  required final pulumi.Input<String> provisioningState,

  /// Property to indicate if the Express Route Gateway has resiliency model of MultiHomed or SingleHomed
  final pulumi.Input<String?>? resiliencyModel,

  /// The resource GUID property of the virtual network gateway resource.
  required final pulumi.Input<String> resourceGuid,

  /// The reference to the VirtualNetworkGatewaySku resource which represents the SKU selected for Virtual network gateway.
  final pulumi.Input<VirtualNetworkGatewaySkuResponse?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// Customer vnet resource id. VirtualNetworkGateway of type local gateway is associated with the customer vnet.
  final pulumi.Input<String?>? vNetExtendedLocationResourceId,

  /// The reference to the VirtualNetworkGatewayPolicyGroup resource which represents the available VirtualNetworkGatewayPolicyGroup for the gateway.
  final pulumi.Input<List<VirtualNetworkGatewayPolicyGroupResponse>?>?
  virtualNetworkGatewayPolicyGroups,

  /// The reference to the VpnClientConfiguration resource which represents the P2S VpnClient configurations.
  final pulumi.Input<VpnClientConfigurationResponse?>? vpnClientConfiguration,

  /// The generation for this VirtualNetworkGateway. Must be None if gatewayType is not VPN.
  final pulumi.Input<String?>? vpnGatewayGeneration,

  /// The type of this virtual network gateway.
  final pulumi.Input<String?>? vpnType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeActive': ?activeActive,
      'adminState': ?adminState,
      'allowRemoteVnetTraffic': ?allowRemoteVnetTraffic,
      'allowVirtualWanTraffic': ?allowVirtualWanTraffic,
      'autoScaleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayAutoScaleConfigurationResponse,
            Map<String, dynamic>
          >(autoScaleConfiguration, (value) => value.toMap()),
      'bgpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BgpSettingsResponse,
            Map<String, dynamic>
          >(bgpSettings, (value) => value.toMap()),
      'customRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpaceResponse,
            Map<String, dynamic>
          >(customRoutes, (value) => value.toMap()),
      'disableIPSecReplayProtection': ?disableIPSecReplayProtection,
      'enableBgp': ?enableBgp,
      'enableBgpRouteTranslationForNat': ?enableBgpRouteTranslationForNat,
      'enableDnsForwarding': ?enableDnsForwarding,
      'enablePrivateIpAddress': ?enablePrivateIpAddress,
      'etag': etag,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'gatewayDefaultSite':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(gatewayDefaultSite, (value) => value.toMap()),
      'gatewayType': ?gatewayType,
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'inboundDnsForwardingEndpoint': inboundDnsForwardingEndpoint,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': name,
      'natRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayNatRuleResponse>,
            List<Map<String, dynamic>>
          >(
            natRules,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayNatRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'resiliencyModel': ?resiliencyModel,
      'resourceGuid': resourceGuid,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewaySkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'type': type,
      'vNetExtendedLocationResourceId': ?vNetExtendedLocationResourceId,
      'virtualNetworkGatewayPolicyGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayPolicyGroupResponse>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkGatewayPolicyGroups,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayPolicyGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnClientConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VpnClientConfigurationResponse,
            Map<String, dynamic>
          >(vpnClientConfiguration, (value) => value.toMap()),
      'vpnGatewayGeneration': ?vpnGatewayGeneration,
      'vpnType': ?vpnType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeActive: pulumi.decodeOptionalInput(
        map['activeActive'],
        pulumi.decodeBool,
      ),
      adminState: pulumi.decodeOptionalInput(
        map['adminState'],
        pulumi.decodeString,
      ),
      allowRemoteVnetTraffic: pulumi.decodeOptionalInput(
        map['allowRemoteVnetTraffic'],
        pulumi.decodeBool,
      ),
      allowVirtualWanTraffic: pulumi.decodeOptionalInput(
        map['allowVirtualWanTraffic'],
        pulumi.decodeBool,
      ),
      autoScaleConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoScaleConfiguration'],
        VirtualNetworkGatewayAutoScaleConfigurationResponse.fromMap,
      ),
      bgpSettings: pulumi.decodeOptionalObjectInput(
        map['bgpSettings'],
        BgpSettingsResponse.fromMap,
      ),
      customRoutes: pulumi.decodeOptionalObjectInput(
        map['customRoutes'],
        AddressSpaceResponse.fromMap,
      ),
      disableIPSecReplayProtection: pulumi.decodeOptionalInput(
        map['disableIPSecReplayProtection'],
        pulumi.decodeBool,
      ),
      enableBgp: pulumi.decodeOptionalInput(
        map['enableBgp'],
        pulumi.decodeBool,
      ),
      enableBgpRouteTranslationForNat: pulumi.decodeOptionalInput(
        map['enableBgpRouteTranslationForNat'],
        pulumi.decodeBool,
      ),
      enableDnsForwarding: pulumi.decodeOptionalInput(
        map['enableDnsForwarding'],
        pulumi.decodeBool,
      ),
      enablePrivateIpAddress: pulumi.decodeOptionalInput(
        map['enablePrivateIpAddress'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      gatewayDefaultSite: pulumi.decodeOptionalObjectInput(
        map['gatewayDefaultSite'],
        SubResourceResponse.fromMap,
      ),
      gatewayType: pulumi.decodeOptionalInput(
        map['gatewayType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      inboundDnsForwardingEndpoint: pulumi.decodeInput(
        map['inboundDnsForwardingEndpoint'],
        pulumi.decodeString,
      ),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayIPConfigurationResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      natRules: pulumi.decodeOptionalInput(
        map['natRules'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayNatRuleResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resiliencyModel: pulumi.decodeOptionalInput(
        map['resiliencyModel'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        VirtualNetworkGatewaySkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vNetExtendedLocationResourceId: pulumi.decodeOptionalInput(
        map['vNetExtendedLocationResourceId'],
        pulumi.decodeString,
      ),
      virtualNetworkGatewayPolicyGroups: pulumi.decodeOptionalInput(
        map['virtualNetworkGatewayPolicyGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayPolicyGroupResponse.fromMap,
        ),
      ),
      vpnClientConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpnClientConfiguration'],
        VpnClientConfigurationResponse.fromMap,
      ),
      vpnGatewayGeneration: pulumi.decodeOptionalInput(
        map['vpnGatewayGeneration'],
        pulumi.decodeString,
      ),
      vpnType: pulumi.decodeOptionalInput(map['vpnType'], pulumi.decodeString),
    );
  }
}
