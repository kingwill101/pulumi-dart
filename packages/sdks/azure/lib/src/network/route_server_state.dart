// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RouteServer resources.
class const RouteServerState({
  /// Whether to enable route exchange between Azure Route Server and the gateway(s).
  final pulumi.Input<bool?>? branchToBranchTrafficEnabled,

  /// The hub routing preference. Valid values are `ASPath`, `ExpressRoute` or `VpnGateway`. Defaults to `ExpressRoute`.
  final pulumi.Input<String?>? hubRoutingPreference,

  /// Specifies the supported Azure location where the Route Server should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Route Server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Public IP Address. This option is required since September 1st 2021. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? publicIpAddressId,

  /// Specifies the name of the Resource Group where the Route Server should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
  final pulumi.Input<String?>? routingState,

  /// The SKU of the Route Server. The only possible value is `Standard`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sku,

  /// The ID of the Subnet that the Route Server will reside. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Azure Route Server requires a dedicated subnet named RouteServerSubnet. The subnet size has to be at least /27 or short prefix (such as /26 or /25) and cannot be attached to any security group, otherwise, you'll receive an error message when deploying the Route Server.
  final pulumi.Input<String?>? subnetId,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<int?>? virtualRouterAsn,
  final pulumi.Input<List<String>?>? virtualRouterIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchToBranchTrafficEnabled': ?branchToBranchTrafficEnabled,
      'hubRoutingPreference': ?hubRoutingPreference,
      'location': ?location,
      'name': ?name,
      'publicIpAddressId': ?publicIpAddressId,
      'resourceGroupName': ?resourceGroupName,
      'routingState': ?routingState,
      'sku': ?sku,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'virtualRouterAsn': ?virtualRouterAsn,
      'virtualRouterIps': ?virtualRouterIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchToBranchTrafficEnabled: pulumi.decodeOptionalInput(
        map['branchToBranchTrafficEnabled'],
        pulumi.decodeBool,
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
      publicIpAddressId: pulumi.decodeOptionalInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingState: pulumi.decodeOptionalInput(
        map['routingState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualRouterAsn: pulumi.decodeOptionalInput(
        map['virtualRouterAsn'],
        pulumi.decodeInt,
      ),
      virtualRouterIps: pulumi.decodeOptionalInput(
        map['virtualRouterIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
