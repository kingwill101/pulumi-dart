// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_hub_route.dart';

/// Input properties used for looking up and filtering VirtualHub resources.
class const VirtualHubState({
  /// The Address Prefix which should be used for this Virtual Hub. Changing this forces a new resource to be created. [The address prefix subnet cannot be smaller than a `/24`. Azure recommends using a `/23`](https://docs.microsoft.com/azure/virtual-wan/virtual-wan-faq#what-is-the-recommended-hub-address-space-during-hub-creation).
  final pulumi.Input<String?>? addressPrefix,

  /// Boolean flag to specify whether branch to branch traffic is allowed. Defaults to `false`.
  final pulumi.Input<bool?>? branchToBranchTrafficEnabled,

  /// The ID of the default Route Table in the Virtual Hub.
  final pulumi.Input<String?>? defaultRouteTableId,

  /// The hub routing preference. Possible values are `ExpressRoute`, `ASPath` and `VpnGateway`. Defaults to `ExpressRoute`.
  final pulumi.Input<String?>? hubRoutingPreference,

  /// Specifies the supported Azure location where the Virtual Hub should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Virtual Hub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group where the Virtual Hub should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// One or more `route` blocks as defined below.
  final pulumi.Input<List<VirtualHubRoute>?>? routes,

  /// The SKU of the Virtual Hub. Possible values are `Basic` and `Standard`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sku,

  /// A mapping of tags to assign to the Virtual Hub.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Autonomous System Number of the Virtual Hub BGP router.
  final pulumi.Input<int?>? virtualRouterAsn,

  /// Minimum instance capacity for the scaling configuration of the Virtual Hub Router. Defaults to `2`.
  final pulumi.Input<int?>? virtualRouterAutoScaleMinCapacity,

  /// The IP addresses of the Virtual Hub BGP router.
  final pulumi.Input<List<String>?>? virtualRouterIps,

  /// The ID of a Virtual WAN within which the Virtual Hub should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualWanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'branchToBranchTrafficEnabled': ?branchToBranchTrafficEnabled,
      'defaultRouteTableId': ?defaultRouteTableId,
      'hubRoutingPreference': ?hubRoutingPreference,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualHubRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<VirtualHubRoute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sku': ?sku,
      'tags': ?tags,
      'virtualRouterAsn': ?virtualRouterAsn,
      'virtualRouterAutoScaleMinCapacity': ?virtualRouterAutoScaleMinCapacity,
      'virtualRouterIps': ?virtualRouterIps,
      'virtualWanId': ?virtualWanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      branchToBranchTrafficEnabled: pulumi.decodeOptionalInput(
        map['branchToBranchTrafficEnabled'],
        pulumi.decodeBool,
      ),
      defaultRouteTableId: pulumi.decodeOptionalInput(
        map['defaultRouteTableId'],
        pulumi.decodeString,
      ),
      hubRoutingPreference: pulumi.decodeOptionalInput(
        map['hubRoutingPreference'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, VirtualHubRoute.fromMap),
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualRouterAsn: pulumi.decodeOptionalInput(
        map['virtualRouterAsn'],
        pulumi.decodeInt,
      ),
      virtualRouterAutoScaleMinCapacity: pulumi.decodeOptionalInput(
        map['virtualRouterAutoScaleMinCapacity'],
        pulumi.decodeInt,
      ),
      virtualRouterIps: pulumi.decodeOptionalInput(
        map['virtualRouterIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualWanId: pulumi.decodeOptionalInput(
        map['virtualWanId'],
        pulumi.decodeString,
      ),
    );
  }
}
