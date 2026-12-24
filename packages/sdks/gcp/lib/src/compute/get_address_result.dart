// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAddress.
class const GetAddressResult({
  /// The IP of the created resource.
  final String? address,

  /// The numeric ID of the created resource.
  final String? addressId,
  final String? addressType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? network,
  final String? networkTier,
  final int? prefixLength,
  final String? project,
  final String? purpose,
  final String? region,

  /// The URI of the created resource.
  final String? selfLink,

  /// Indicates if the address is used. Possible values are: RESERVED or IN_USE.
  final String? status,
  final String? subnetwork,
  final String? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'addressId': ?addressId,
      'addressType': ?addressType,
      'id': ?id,
      'name': ?name,
      'network': ?network,
      'networkTier': ?networkTier,
      'prefixLength': ?prefixLength,
      'project': ?project,
      'purpose': ?purpose,
      'region': ?region,
      'selfLink': ?selfLink,
      'status': ?status,
      'subnetwork': ?subnetwork,
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptional(map['address'], pulumi.decodeString),
      addressId: pulumi.decodeOptional(map['addressId'], pulumi.decodeString),
      addressType: pulumi.decodeOptional(
        map['addressType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkTier: pulumi.decodeOptional(
        map['networkTier'],
        pulumi.decodeString,
      ),
      prefixLength: pulumi.decodeOptional(
        map['prefixLength'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      purpose: pulumi.decodeOptional(map['purpose'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subnetwork: pulumi.decodeOptional(map['subnetwork'], pulumi.decodeString),
      users: pulumi.decodeOptional(map['users'], pulumi.decodeString),
    );
  }
}
