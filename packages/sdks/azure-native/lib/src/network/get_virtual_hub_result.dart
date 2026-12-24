// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'virtual_hub_route_table_response.dart';
import 'virtual_hub_route_table_v2_response.dart';
import 'virtual_router_auto_scale_configuration_response.dart';

/// Result data returned by getVirtualHub.
class const GetVirtualHubResult({
  /// Address-prefix for this VirtualHub.
  final String? addressPrefix,

  /// Flag to control transit for VirtualRouter hub.
  final bool? allowBranchToBranchTraffic,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The azureFirewall associated with this VirtualHub.
  final SubResourceResponse? azureFirewall,

  /// List of references to Bgp Connections.
  final List<SubResourceResponse>? bgpConnections,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The expressRouteGateway associated with this VirtualHub.
  final SubResourceResponse? expressRouteGateway,

  /// The hubRoutingPreference of this VirtualHub.
  final String? hubRoutingPreference,

  /// Resource ID.
  final String? id,

  /// List of references to IpConfigurations.
  final List<SubResourceResponse>? ipConfigurations,

  /// Kind of service virtual hub. This is metadata used for the Azure portal experience for Route Server.
  final String? kind,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The P2SVpnGateway associated with this VirtualHub.
  final SubResourceResponse? p2SVpnGateway,

  /// The preferred gateway to route on-prem traffic
  final String? preferredRoutingGateway,

  /// The provisioning state of the virtual hub resource.
  final String? provisioningState,

  /// List of references to RouteMaps.
  final List<SubResourceResponse>? routeMaps,

  /// The routeTable associated with this virtual hub.
  final VirtualHubRouteTableResponse? routeTable,

  /// The routing state.
  final String? routingState,

  /// The securityPartnerProvider associated with this VirtualHub.
  final SubResourceResponse? securityPartnerProvider,

  /// The Security Provider name.
  final String? securityProviderName,

  /// The sku of this VirtualHub.
  final String? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// List of all virtual hub route table v2s associated with this VirtualHub.
  final List<VirtualHubRouteTableV2Response>? virtualHubRouteTableV2s,

  /// VirtualRouter ASN.
  final double? virtualRouterAsn,

  /// The VirtualHub Router autoscale configuration.
  final VirtualRouterAutoScaleConfigurationResponse?
  virtualRouterAutoScaleConfiguration,

  /// VirtualRouter IPs.
  final List<String>? virtualRouterIps,

  /// The VirtualWAN to which the VirtualHub belongs.
  final SubResourceResponse? virtualWan,

  /// The VpnGateway associated with this VirtualHub.
  final SubResourceResponse? vpnGateway,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'allowBranchToBranchTraffic': ?allowBranchToBranchTraffic,
      'azureApiVersion': ?azureApiVersion,
      'azureFirewall': ?azureFirewall?.toMap(),
      'bgpConnections': ?switch (bgpConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'etag': ?etag,
      'expressRouteGateway': ?expressRouteGateway?.toMap(),
      'hubRoutingPreference': ?hubRoutingPreference,
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'p2SVpnGateway': ?p2SVpnGateway?.toMap(),
      'preferredRoutingGateway': ?preferredRoutingGateway,
      'provisioningState': ?provisioningState,
      'routeMaps': ?switch (routeMaps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'routeTable': ?routeTable?.toMap(),
      'routingState': ?routingState,
      'securityPartnerProvider': ?securityPartnerProvider?.toMap(),
      'securityProviderName': ?securityProviderName,
      'sku': ?sku,
      'tags': ?tags,
      'type': ?type,
      'virtualHubRouteTableV2s': ?switch (virtualHubRouteTableV2s) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualHubRouteTableV2Response,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'virtualRouterAsn': ?virtualRouterAsn,
      'virtualRouterAutoScaleConfiguration':
          ?virtualRouterAutoScaleConfiguration?.toMap(),
      'virtualRouterIps': ?virtualRouterIps,
      'virtualWan': ?virtualWan?.toMap(),
      'vpnGateway': ?vpnGateway?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptional(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      allowBranchToBranchTraffic: pulumi.decodeOptional(
        map['allowBranchToBranchTraffic'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureFirewall: pulumi.decodeNullableObject(
        map['azureFirewall'],
        SubResourceResponse.fromMap,
      ),
      bgpConnections: pulumi.decodeOptional(
        map['bgpConnections'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expressRouteGateway: pulumi.decodeNullableObject(
        map['expressRouteGateway'],
        SubResourceResponse.fromMap,
      ),
      hubRoutingPreference: pulumi.decodeOptional(
        map['hubRoutingPreference'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      p2SVpnGateway: pulumi.decodeNullableObject(
        map['p2SVpnGateway'],
        SubResourceResponse.fromMap,
      ),
      preferredRoutingGateway: pulumi.decodeOptional(
        map['preferredRoutingGateway'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routeMaps: pulumi.decodeOptional(
        map['routeMaps'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      routeTable: pulumi.decodeNullableObject(
        map['routeTable'],
        VirtualHubRouteTableResponse.fromMap,
      ),
      routingState: pulumi.decodeOptional(
        map['routingState'],
        pulumi.decodeString,
      ),
      securityPartnerProvider: pulumi.decodeNullableObject(
        map['securityPartnerProvider'],
        SubResourceResponse.fromMap,
      ),
      securityProviderName: pulumi.decodeOptional(
        map['securityProviderName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualHubRouteTableV2s: pulumi.decodeOptional(
        map['virtualHubRouteTableV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualHubRouteTableV2Response.fromMap,
        ),
      ),
      virtualRouterAsn: pulumi.decodeOptional(
        map['virtualRouterAsn'],
        pulumi.decodeNumber,
      ),
      virtualRouterAutoScaleConfiguration: pulumi.decodeNullableObject(
        map['virtualRouterAutoScaleConfiguration'],
        VirtualRouterAutoScaleConfigurationResponse.fromMap,
      ),
      virtualRouterIps: pulumi.decodeOptional(
        map['virtualRouterIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualWan: pulumi.decodeNullableObject(
        map['virtualWan'],
        SubResourceResponse.fromMap,
      ),
      vpnGateway: pulumi.decodeNullableObject(
        map['vpnGateway'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
