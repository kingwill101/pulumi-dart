// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_port_identity.dart';
import 'express_route_port_link1.dart';
import 'express_route_port_link2.dart';

/// Input properties used for looking up and filtering ExpressRoutePort resources.
class const ExpressRoutePortState({
  /// Bandwidth of the Express Route Port in Gbps. Changing this forces a new Express Route Port to be created.
  final pulumi.Input<int?>? bandwidthInGbps,

  /// The billing type of the Express Route Port. Possible values are `MeteredData` and `UnlimitedData`. Defaults to `MeteredData`.
  final pulumi.Input<String?>? billingType,

  /// The encapsulation method used for the Express Route Port. Changing this forces a new Express Route Port to be created. Possible values are: `Dot1Q`, `QinQ`.
  final pulumi.Input<String?>? encapsulation,

  /// The EtherType of the Express Route Port.
  final pulumi.Input<String?>? ethertype,

  /// The resource GUID of the Express Route Port.
  final pulumi.Input<String?>? guid,

  /// An `identity` block as defined below.
  final pulumi.Input<ExpressRoutePortIdentity?>? identity,

  /// A list of `link` blocks as defined below.
  final pulumi.Input<ExpressRoutePortLink1?>? link1,

  /// A list of `link` blocks as defined below.
  final pulumi.Input<ExpressRoutePortLink2?>? link2,

  /// The Azure Region where the Express Route Port should exist. Changing this forces a new Express Route Port to be created.
  final pulumi.Input<String?>? location,

  /// The maximum transmission unit of the Express Route Port.
  final pulumi.Input<String?>? mtu,

  /// The name which should be used for this Express Route Port. Changing this forces a new Express Route Port to be created.
  final pulumi.Input<String?>? name,

  /// The name of the peering location that this Express Route Port is physically mapped to. Changing this forces a new Express Route Port to be created.
  final pulumi.Input<String?>? peeringLocation,

  /// The name of the Resource Group where the Express Route Port should exist. Changing this forces a new Express Route Port to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Express Route Port.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthInGbps': ?bandwidthInGbps,
      'billingType': ?billingType,
      'encapsulation': ?encapsulation,
      'ethertype': ?ethertype,
      'guid': ?guid,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRoutePortIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'link1':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRoutePortLink1,
            Map<String, dynamic>
          >(link1, (value) => value.toMap()),
      'link2':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRoutePortLink2,
            Map<String, dynamic>
          >(link2, (value) => value.toMap()),
      'location': ?location,
      'mtu': ?mtu,
      'name': ?name,
      'peeringLocation': ?peeringLocation,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthInGbps: pulumi.decodeOptionalInput(
        map['bandwidthInGbps'],
        pulumi.decodeInt,
      ),
      billingType: pulumi.decodeOptionalInput(
        map['billingType'],
        pulumi.decodeString,
      ),
      encapsulation: pulumi.decodeOptionalInput(
        map['encapsulation'],
        pulumi.decodeString,
      ),
      ethertype: pulumi.decodeOptionalInput(
        map['ethertype'],
        pulumi.decodeString,
      ),
      guid: pulumi.decodeOptionalInput(map['guid'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ExpressRoutePortIdentity.fromMap,
      ),
      link1: pulumi.decodeOptionalObjectInput(
        map['link1'],
        ExpressRoutePortLink1.fromMap,
      ),
      link2: pulumi.decodeOptionalObjectInput(
        map['link2'],
        ExpressRoutePortLink2.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mtu: pulumi.decodeOptionalInput(map['mtu'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peeringLocation: pulumi.decodeOptionalInput(
        map['peeringLocation'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
