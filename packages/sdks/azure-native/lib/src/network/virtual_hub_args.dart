// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';
import 'virtual_hub_route_table.dart';
import 'virtual_hub_route_table_v2.dart';
import 'virtual_router_auto_scale_configuration.dart';

/// {@template pulumi_network_virtual_hub_args_doc}
/// The set of arguments for VirtualHub.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_hub_args_doc}
class const VirtualHubArgs({
  /// Address-prefix for this VirtualHub.
  final pulumi.Input<String?>? addressPrefix,

  /// Flag to control transit for VirtualRouter hub.
  final pulumi.Input<bool?>? allowBranchToBranchTraffic,

  /// The azureFirewall associated with this VirtualHub.
  final pulumi.Input<SubResource?>? azureFirewall,

  /// The expressRouteGateway associated with this VirtualHub.
  final pulumi.Input<SubResource?>? expressRouteGateway,

  /// The hubRoutingPreference of this VirtualHub.
  final pulumi.Input<dynamic>? hubRoutingPreference,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The P2SVpnGateway associated with this VirtualHub.
  final pulumi.Input<SubResource?>? p2SVpnGateway,

  /// The preferred gateway to route on-prem traffic
  final pulumi.Input<dynamic>? preferredRoutingGateway,

  /// The resource group name of the VirtualHub.
  required final pulumi.Input<String> resourceGroupName,

  /// The routeTable associated with this virtual hub.
  final pulumi.Input<VirtualHubRouteTable?>? routeTable,

  /// The securityPartnerProvider associated with this VirtualHub.
  final pulumi.Input<SubResource?>? securityPartnerProvider,

  /// The Security Provider name.
  final pulumi.Input<String?>? securityProviderName,

  /// The sku of this VirtualHub.
  final pulumi.Input<String?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the VirtualHub.
  final pulumi.Input<String?>? virtualHubName,

  /// List of all virtual hub route table v2s associated with this VirtualHub.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<VirtualHubRouteTableV2>?>? virtualHubRouteTableV2s,

  /// VirtualRouter ASN.
  final pulumi.Input<double?>? virtualRouterAsn,

  /// The VirtualHub Router autoscale configuration.
  final pulumi.Input<VirtualRouterAutoScaleConfiguration?>?
  virtualRouterAutoScaleConfiguration,

  /// VirtualRouter IPs.
  final pulumi.Input<List<String>?>? virtualRouterIps,

  /// The VirtualWAN to which the VirtualHub belongs.
  final pulumi.Input<SubResource?>? virtualWan,

  /// The VpnGateway associated with this VirtualHub.
  final pulumi.Input<SubResource?>? vpnGateway,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'allowBranchToBranchTraffic': ?allowBranchToBranchTraffic,
      'azureFirewall':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(azureFirewall, (value) => value.toMap()),
      'expressRouteGateway':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(expressRouteGateway, (value) => value.toMap()),
      'hubRoutingPreference': ?hubRoutingPreference,
      'id': ?id,
      'location': ?location,
      'p2SVpnGateway':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(p2SVpnGateway, (value) => value.toMap()),
      'preferredRoutingGateway': ?preferredRoutingGateway,
      'resourceGroupName': resourceGroupName,
      'routeTable':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualHubRouteTable,
            Map<String, dynamic>
          >(routeTable, (value) => value.toMap()),
      'securityPartnerProvider':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(securityPartnerProvider, (value) => value.toMap()),
      'securityProviderName': ?securityProviderName,
      'sku': ?sku,
      'tags': ?tags,
      'virtualHubName': ?virtualHubName,
      'virtualHubRouteTableV2s':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualHubRouteTableV2>,
            List<Map<String, dynamic>>
          >(
            virtualHubRouteTableV2s,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualHubRouteTableV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualRouterAsn': ?virtualRouterAsn,
      'virtualRouterAutoScaleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualRouterAutoScaleConfiguration,
            Map<String, dynamic>
          >(virtualRouterAutoScaleConfiguration, (value) => value.toMap()),
      'virtualRouterIps': ?virtualRouterIps,
      'virtualWan':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualWan, (value) => value.toMap()),
      'vpnGateway':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(vpnGateway, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      allowBranchToBranchTraffic: pulumi.decodeOptionalInput(
        map['allowBranchToBranchTraffic'],
        pulumi.decodeBool,
      ),
      azureFirewall: pulumi.decodeOptionalObjectInput(
        map['azureFirewall'],
        SubResource.fromMap,
      ),
      expressRouteGateway: pulumi.decodeOptionalObjectInput(
        map['expressRouteGateway'],
        SubResource.fromMap,
      ),
      hubRoutingPreference: pulumi.decodeOptionalInput(
        map['hubRoutingPreference'],
        (value) => value,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      p2SVpnGateway: pulumi.decodeOptionalObjectInput(
        map['p2SVpnGateway'],
        SubResource.fromMap,
      ),
      preferredRoutingGateway: pulumi.decodeOptionalInput(
        map['preferredRoutingGateway'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeTable: pulumi.decodeOptionalObjectInput(
        map['routeTable'],
        VirtualHubRouteTable.fromMap,
      ),
      securityPartnerProvider: pulumi.decodeOptionalObjectInput(
        map['securityPartnerProvider'],
        SubResource.fromMap,
      ),
      securityProviderName: pulumi.decodeOptionalInput(
        map['securityProviderName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHubName: pulumi.decodeOptionalInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
      virtualHubRouteTableV2s: pulumi.decodeOptionalInput(
        map['virtualHubRouteTableV2s'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualHubRouteTableV2.fromMap),
      ),
      virtualRouterAsn: pulumi.decodeOptionalInput(
        map['virtualRouterAsn'],
        pulumi.decodeNumber,
      ),
      virtualRouterAutoScaleConfiguration: pulumi.decodeOptionalObjectInput(
        map['virtualRouterAutoScaleConfiguration'],
        VirtualRouterAutoScaleConfiguration.fromMap,
      ),
      virtualRouterIps: pulumi.decodeOptionalInput(
        map['virtualRouterIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualWan: pulumi.decodeOptionalObjectInput(
        map['virtualWan'],
        SubResource.fromMap,
      ),
      vpnGateway: pulumi.decodeOptionalObjectInput(
        map['vpnGateway'],
        SubResource.fromMap,
      ),
    );
  }
}
