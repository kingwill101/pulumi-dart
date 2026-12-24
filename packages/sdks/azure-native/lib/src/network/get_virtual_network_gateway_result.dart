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

/// Result data returned by getVirtualNetworkGateway.
class const GetVirtualNetworkGatewayResult({
  /// ActiveActive flag.
  final bool? activeActive,

  /// Property to indicate if the Express Route Gateway serves traffic when there are multiple Express Route Gateways in the vnet
  final String? adminState,

  /// Configure this gateway to accept traffic from other Azure Virtual Networks. This configuration does not support connectivity to Azure Virtual WAN.
  final bool? allowRemoteVnetTraffic,

  /// Configures this gateway to accept traffic from remote Virtual WAN networks.
  final bool? allowVirtualWanTraffic,

  /// Autoscale configuration for virutal network gateway
  final VirtualNetworkGatewayAutoScaleConfigurationResponse?
  autoScaleConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Virtual network gateway's BGP speaker settings.
  final BgpSettingsResponse? bgpSettings,

  /// The reference to the address space resource which represents the custom routes address space specified by the customer for virtual network gateway and VpnClient.
  final AddressSpaceResponse? customRoutes,

  /// disableIPSecReplayProtection flag.
  final bool? disableIPSecReplayProtection,

  /// Whether BGP is enabled for this virtual network gateway or not.
  final bool? enableBgp,

  /// EnableBgpRouteTranslationForNat flag.
  final bool? enableBgpRouteTranslationForNat,

  /// Whether dns forwarding is enabled or not.
  final bool? enableDnsForwarding,

  /// Whether private IP needs to be enabled on this gateway for connections or not.
  final bool? enablePrivateIpAddress,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The extended location of type local virtual network gateway.
  final ExtendedLocationResponse? extendedLocation,

  /// The reference to the LocalNetworkGateway resource which represents local network site having default routes. Assign Null value in case of removing existing default site setting.
  final SubResourceResponse? gatewayDefaultSite,

  /// The type of this virtual network gateway.
  final String? gatewayType,

  /// Resource ID.
  final String? id,

  /// The identity of the virtual network gateway, if configured.
  final ManagedServiceIdentityResponse? identity,

  /// The IP address allocated by the gateway to which dns requests can be sent.
  final String? inboundDnsForwardingEndpoint,

  /// IP configurations for virtual network gateway.
  final List<VirtualNetworkGatewayIPConfigurationResponse>? ipConfigurations,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// NatRules for virtual network gateway.
  final List<VirtualNetworkGatewayNatRuleResponse>? natRules,

  /// The provisioning state of the virtual network gateway resource.
  final String? provisioningState,

  /// Property to indicate if the Express Route Gateway has resiliency model of MultiHomed or SingleHomed
  final String? resiliencyModel,

  /// The resource GUID property of the virtual network gateway resource.
  final String? resourceGuid,

  /// The reference to the VirtualNetworkGatewaySku resource which represents the SKU selected for Virtual network gateway.
  final VirtualNetworkGatewaySkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// Customer vnet resource id. VirtualNetworkGateway of type local gateway is associated with the customer vnet.
  final String? vNetExtendedLocationResourceId,

  /// The reference to the VirtualNetworkGatewayPolicyGroup resource which represents the available VirtualNetworkGatewayPolicyGroup for the gateway.
  final List<VirtualNetworkGatewayPolicyGroupResponse>?
  virtualNetworkGatewayPolicyGroups,

  /// The reference to the VpnClientConfiguration resource which represents the P2S VpnClient configurations.
  final VpnClientConfigurationResponse? vpnClientConfiguration,

  /// The generation for this VirtualNetworkGateway. Must be None if gatewayType is not VPN.
  final String? vpnGatewayGeneration,

  /// The type of this virtual network gateway.
  final String? vpnType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeActive': ?activeActive,
      'adminState': ?adminState,
      'allowRemoteVnetTraffic': ?allowRemoteVnetTraffic,
      'allowVirtualWanTraffic': ?allowVirtualWanTraffic,
      'autoScaleConfiguration': ?autoScaleConfiguration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'bgpSettings': ?bgpSettings?.toMap(),
      'customRoutes': ?customRoutes?.toMap(),
      'disableIPSecReplayProtection': ?disableIPSecReplayProtection,
      'enableBgp': ?enableBgp,
      'enableBgpRouteTranslationForNat': ?enableBgpRouteTranslationForNat,
      'enableDnsForwarding': ?enableDnsForwarding,
      'enablePrivateIpAddress': ?enablePrivateIpAddress,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'gatewayDefaultSite': ?gatewayDefaultSite?.toMap(),
      'gatewayType': ?gatewayType,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'inboundDnsForwardingEndpoint': ?inboundDnsForwardingEndpoint,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualNetworkGatewayIPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'natRules': ?switch (natRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualNetworkGatewayNatRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'resiliencyModel': ?resiliencyModel,
      'resourceGuid': ?resourceGuid,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vNetExtendedLocationResourceId': ?vNetExtendedLocationResourceId,
      'virtualNetworkGatewayPolicyGroups':
          ?switch (virtualNetworkGatewayPolicyGroups) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                VirtualNetworkGatewayPolicyGroupResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'vpnClientConfiguration': ?vpnClientConfiguration?.toMap(),
      'vpnGatewayGeneration': ?vpnGatewayGeneration,
      'vpnType': ?vpnType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeActive: pulumi.decodeOptional(
        map['activeActive'],
        pulumi.decodeBool,
      ),
      adminState: pulumi.decodeOptional(map['adminState'], pulumi.decodeString),
      allowRemoteVnetTraffic: pulumi.decodeOptional(
        map['allowRemoteVnetTraffic'],
        pulumi.decodeBool,
      ),
      allowVirtualWanTraffic: pulumi.decodeOptional(
        map['allowVirtualWanTraffic'],
        pulumi.decodeBool,
      ),
      autoScaleConfiguration: pulumi.decodeNullableObject(
        map['autoScaleConfiguration'],
        VirtualNetworkGatewayAutoScaleConfigurationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bgpSettings: pulumi.decodeNullableObject(
        map['bgpSettings'],
        BgpSettingsResponse.fromMap,
      ),
      customRoutes: pulumi.decodeNullableObject(
        map['customRoutes'],
        AddressSpaceResponse.fromMap,
      ),
      disableIPSecReplayProtection: pulumi.decodeOptional(
        map['disableIPSecReplayProtection'],
        pulumi.decodeBool,
      ),
      enableBgp: pulumi.decodeOptional(map['enableBgp'], pulumi.decodeBool),
      enableBgpRouteTranslationForNat: pulumi.decodeOptional(
        map['enableBgpRouteTranslationForNat'],
        pulumi.decodeBool,
      ),
      enableDnsForwarding: pulumi.decodeOptional(
        map['enableDnsForwarding'],
        pulumi.decodeBool,
      ),
      enablePrivateIpAddress: pulumi.decodeOptional(
        map['enablePrivateIpAddress'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      gatewayDefaultSite: pulumi.decodeNullableObject(
        map['gatewayDefaultSite'],
        SubResourceResponse.fromMap,
      ),
      gatewayType: pulumi.decodeOptional(
        map['gatewayType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      inboundDnsForwardingEndpoint: pulumi.decodeOptional(
        map['inboundDnsForwardingEndpoint'],
        pulumi.decodeString,
      ),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayIPConfigurationResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      natRules: pulumi.decodeOptional(
        map['natRules'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayNatRuleResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resiliencyModel: pulumi.decodeOptional(
        map['resiliencyModel'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        VirtualNetworkGatewaySkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vNetExtendedLocationResourceId: pulumi.decodeOptional(
        map['vNetExtendedLocationResourceId'],
        pulumi.decodeString,
      ),
      virtualNetworkGatewayPolicyGroups: pulumi.decodeOptional(
        map['virtualNetworkGatewayPolicyGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayPolicyGroupResponse.fromMap,
        ),
      ),
      vpnClientConfiguration: pulumi.decodeNullableObject(
        map['vpnClientConfiguration'],
        VpnClientConfigurationResponse.fromMap,
      ),
      vpnGatewayGeneration: pulumi.decodeOptional(
        map['vpnGatewayGeneration'],
        pulumi.decodeString,
      ),
      vpnType: pulumi.decodeOptional(map['vpnType'], pulumi.decodeString),
    );
  }
}
