// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVpc.
class const GetVpcResult({
  /// The date and time of when the VPC was created.
  final String? createdAt,

  /// A boolean indicating whether or not the VPC is the default one for the region.
  final bool? default_,

  /// A free-form text field describing the VPC.
  final String? description,

  /// The unique identifier for the VPC.
  final String? id,

  /// The range of IP addresses for the VPC in CIDR notation.
  final String? ipRange,

  /// The name of the VPC.
  final String? name,

  /// The DigitalOcean region slug for the VPC's location.
  final String? region,

  /// The uniform resource name (URN) for the VPC.
  final String? urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'default': ?default_,
      'description': ?description,
      'id': ?id,
      'ipRange': ?ipRange,
      'name': ?name,
      'region': ?region,
      'urn': ?urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      default_: pulumi.decodeOptional(map['default'], pulumi.decodeBool),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipRange: pulumi.decodeOptional(map['ipRange'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
    );
  }
}
