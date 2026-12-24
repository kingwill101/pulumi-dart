// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_network_virtual_router_args_doc}
/// The set of arguments for VirtualRouter.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_router_args_doc}
class const VirtualRouterArgs({
  /// The Gateway on which VirtualRouter is hosted.
  final pulumi.Input<SubResource?>? hostedGateway,

  /// The Subnet on which VirtualRouter is hosted.
  final pulumi.Input<SubResource?>? hostedSubnet,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// VirtualRouter ASN.
  final pulumi.Input<double?>? virtualRouterAsn,

  /// VirtualRouter IPs.
  final pulumi.Input<List<String>?>? virtualRouterIps,

  /// The name of the Virtual Router.
  final pulumi.Input<String?>? virtualRouterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostedGateway':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(hostedGateway, (value) => value.toMap()),
      'hostedSubnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(hostedSubnet, (value) => value.toMap()),
      'id': ?id,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualRouterAsn': ?virtualRouterAsn,
      'virtualRouterIps': ?virtualRouterIps,
      'virtualRouterName': ?virtualRouterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostedGateway: pulumi.decodeOptionalObjectInput(
        map['hostedGateway'],
        SubResource.fromMap,
      ),
      hostedSubnet: pulumi.decodeOptionalObjectInput(
        map['hostedSubnet'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualRouterAsn: pulumi.decodeOptionalInput(
        map['virtualRouterAsn'],
        pulumi.decodeNumber,
      ),
      virtualRouterIps: pulumi.decodeOptionalInput(
        map['virtualRouterIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualRouterName: pulumi.decodeOptionalInput(
        map['virtualRouterName'],
        pulumi.decodeString,
      ),
    );
  }
}
