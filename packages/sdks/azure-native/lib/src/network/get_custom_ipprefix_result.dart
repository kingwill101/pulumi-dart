// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getCustomIPPrefix.
class const GetCustomIPPrefixResult({
  /// The ASN for CIDR advertising. Should be an integer as string.
  final String? asn,

  /// Authorization message for WAN validation.
  final String? authorizationMessage,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The list of all Children for IPv6 /48 CustomIpPrefix.
  final List<SubResourceResponse>? childCustomIpPrefixes,

  /// The prefix range in CIDR notation. Should include the start address and the prefix length.
  final String? cidr,

  /// The commissioned state of the Custom IP Prefix.
  final String? commissionedState,

  /// The Parent CustomIpPrefix for IPv6 /64 CustomIpPrefix.
  final SubResourceResponse? customIpPrefixParent,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Whether to do express route advertise.
  final bool? expressRouteAdvertise,

  /// The extended location of the custom IP prefix.
  final ExtendedLocationResponse? extendedLocation,

  /// The reason why resource is in failed state.
  final String? failedReason,

  /// The Geo for CIDR advertising. Should be an Geo code.
  final String? geo,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Whether to Advertise the range to Internet.
  final bool? noInternetAdvertise,

  /// Type of custom IP prefix. Should be Singular, Parent, or Child.
  final String? prefixType,

  /// The provisioning state of the custom IP prefix resource.
  final String? provisioningState,

  /// The list of all referenced PublicIpPrefixes.
  final List<SubResourceResponse>? publicIpPrefixes,

  /// The resource GUID property of the custom IP prefix resource.
  final String? resourceGuid,

  /// Signed message for WAN validation.
  final String? signedMessage,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'authorizationMessage': ?authorizationMessage,
      'azureApiVersion': ?azureApiVersion,
      'childCustomIpPrefixes': ?switch (childCustomIpPrefixes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'cidr': ?cidr,
      'commissionedState': ?commissionedState,
      'customIpPrefixParent': ?customIpPrefixParent?.toMap(),
      'etag': ?etag,
      'expressRouteAdvertise': ?expressRouteAdvertise,
      'extendedLocation': ?extendedLocation?.toMap(),
      'failedReason': ?failedReason,
      'geo': ?geo,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'noInternetAdvertise': ?noInternetAdvertise,
      'prefixType': ?prefixType,
      'provisioningState': ?provisioningState,
      'publicIpPrefixes': ?switch (publicIpPrefixes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceGuid': ?resourceGuid,
      'signedMessage': ?signedMessage,
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptional(map['asn'], pulumi.decodeString),
      authorizationMessage: pulumi.decodeOptional(
        map['authorizationMessage'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      childCustomIpPrefixes: pulumi.decodeOptional(
        map['childCustomIpPrefixes'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      cidr: pulumi.decodeOptional(map['cidr'], pulumi.decodeString),
      commissionedState: pulumi.decodeOptional(
        map['commissionedState'],
        pulumi.decodeString,
      ),
      customIpPrefixParent: pulumi.decodeNullableObject(
        map['customIpPrefixParent'],
        SubResourceResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expressRouteAdvertise: pulumi.decodeOptional(
        map['expressRouteAdvertise'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      failedReason: pulumi.decodeOptional(
        map['failedReason'],
        pulumi.decodeString,
      ),
      geo: pulumi.decodeOptional(map['geo'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      noInternetAdvertise: pulumi.decodeOptional(
        map['noInternetAdvertise'],
        pulumi.decodeBool,
      ),
      prefixType: pulumi.decodeOptional(map['prefixType'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIpPrefixes: pulumi.decodeOptional(
        map['publicIpPrefixes'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      signedMessage: pulumi.decodeOptional(
        map['signedMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
