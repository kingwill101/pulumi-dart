// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Result data returned by getVirtualRouter.
class const GetVirtualRouterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The Gateway on which VirtualRouter is hosted.
  final SubResourceResponse? hostedGateway,

  /// The Subnet on which VirtualRouter is hosted.
  final SubResourceResponse? hostedSubnet,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// List of references to VirtualRouterPeerings.
  final List<SubResourceResponse>? peerings,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// VirtualRouter ASN.
  final double? virtualRouterAsn,

  /// VirtualRouter IPs.
  final List<String>? virtualRouterIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'hostedGateway': ?hostedGateway?.toMap(),
      'hostedSubnet': ?hostedSubnet?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'peerings': ?switch (peerings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'provisioningState': ?provisioningState,
      'tags': ?tags,
      'type': ?type,
      'virtualRouterAsn': ?virtualRouterAsn,
      'virtualRouterIps': ?virtualRouterIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hostedGateway: pulumi.decodeNullableObject(
        map['hostedGateway'],
        SubResourceResponse.fromMap,
      ),
      hostedSubnet: pulumi.decodeNullableObject(
        map['hostedSubnet'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerings: pulumi.decodeOptional(
        map['peerings'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualRouterAsn: pulumi.decodeOptional(
        map['virtualRouterAsn'],
        pulumi.decodeNumber,
      ),
      virtualRouterIps: pulumi.decodeOptional(
        map['virtualRouterIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
