// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_custom_ipprefix_args_doc}
/// The set of arguments for CustomIPPrefix.
/// {@endtemplate}
/// {@macro pulumi_network_custom_ipprefix_args_doc}
class const CustomIPPrefixArgs({
  /// The ASN for CIDR advertising. Should be an integer as string.
  final pulumi.Input<String?>? asn,

  /// Authorization message for WAN validation.
  final pulumi.Input<String?>? authorizationMessage,

  /// The prefix range in CIDR notation. Should include the start address and the prefix length.
  final pulumi.Input<String?>? cidr,

  /// The commissioned state of the Custom IP Prefix.
  final pulumi.Input<dynamic>? commissionedState,

  /// The name of the custom IP prefix.
  final pulumi.Input<String?>? customIpPrefixName,

  /// The Parent CustomIpPrefix for IPv6 /64 CustomIpPrefix.
  final pulumi.Input<SubResource?>? customIpPrefixParent,

  /// Whether to do express route advertise.
  final pulumi.Input<bool?>? expressRouteAdvertise,

  /// The extended location of the custom IP prefix.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The Geo for CIDR advertising. Should be an Geo code.
  final pulumi.Input<dynamic>? geo,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Whether to Advertise the range to Internet.
  final pulumi.Input<bool?>? noInternetAdvertise,

  /// Type of custom IP prefix. Should be Singular, Parent, or Child.
  final pulumi.Input<dynamic>? prefixType,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Signed message for WAN validation.
  final pulumi.Input<String?>? signedMessage,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'authorizationMessage': ?authorizationMessage,
      'cidr': ?cidr,
      'commissionedState': ?commissionedState,
      'customIpPrefixName': ?customIpPrefixName,
      'customIpPrefixParent':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(customIpPrefixParent, (value) => value.toMap()),
      'expressRouteAdvertise': ?expressRouteAdvertise,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'geo': ?geo,
      'id': ?id,
      'location': ?location,
      'noInternetAdvertise': ?noInternetAdvertise,
      'prefixType': ?prefixType,
      'resourceGroupName': resourceGroupName,
      'signedMessage': ?signedMessage,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeString),
      authorizationMessage: pulumi.decodeOptionalInput(
        map['authorizationMessage'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      commissionedState: pulumi.decodeOptionalInput(
        map['commissionedState'],
        (value) => value,
      ),
      customIpPrefixName: pulumi.decodeOptionalInput(
        map['customIpPrefixName'],
        pulumi.decodeString,
      ),
      customIpPrefixParent: pulumi.decodeOptionalObjectInput(
        map['customIpPrefixParent'],
        SubResource.fromMap,
      ),
      expressRouteAdvertise: pulumi.decodeOptionalInput(
        map['expressRouteAdvertise'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      geo: pulumi.decodeOptionalInput(map['geo'], (value) => value),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      noInternetAdvertise: pulumi.decodeOptionalInput(
        map['noInternetAdvertise'],
        pulumi.decodeBool,
      ),
      prefixType: pulumi.decodeOptionalInput(
        map['prefixType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      signedMessage: pulumi.decodeOptionalInput(
        map['signedMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
