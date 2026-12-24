// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRoute.
class const GetRouteResult({
  /// The destination CIDR to which the route applies.
  final String? addressPrefix,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// A value indicating whether this route overrides overlapping BGP routes regardless of LPM.
  final bool? hasBgpOverride,

  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The IP address packets should be forwarded to. Next hop values are only allowed in routes where the next hop type is VirtualAppliance.
  final String? nextHopIpAddress,

  /// The type of Azure hop the packet should be sent to.
  final String? nextHopType,

  /// The provisioning state of the route resource.
  final String? provisioningState,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'hasBgpOverride': ?hasBgpOverride,
      'id': ?id,
      'name': ?name,
      'nextHopIpAddress': ?nextHopIpAddress,
      'nextHopType': ?nextHopType,
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptional(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hasBgpOverride: pulumi.decodeOptional(
        map['hasBgpOverride'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextHopIpAddress: pulumi.decodeOptional(
        map['nextHopIpAddress'],
        pulumi.decodeString,
      ),
      nextHopType: pulumi.decodeOptional(
        map['nextHopType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
