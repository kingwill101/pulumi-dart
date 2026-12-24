// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServiceNetwork.
class const GetServiceNetworkResult({
  /// ARN of the Service Network.
  final String? arn,

  /// Authentication type for the service network. Either `NONE` or `AWS_IAM`.
  final String? authType,

  /// Date and time the service network was created.
  final String? createdAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date and time the service network was last updated.
  final String? lastUpdatedAt,

  /// Name of the service network.
  final String? name,

  /// Number of services associated with this service network.
  final int? numberOfAssociatedServices,

  /// Number of VPCs associated with this service network.
  final int? numberOfAssociatedVpcs,
  final String? region,
  final String? serviceNetworkIdentifier,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authType': ?authType,
      'createdAt': ?createdAt,
      'id': ?id,
      'lastUpdatedAt': ?lastUpdatedAt,
      'name': ?name,
      'numberOfAssociatedServices': ?numberOfAssociatedServices,
      'numberOfAssociatedVpcs': ?numberOfAssociatedVpcs,
      'region': ?region,
      'serviceNetworkIdentifier': ?serviceNetworkIdentifier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authType: pulumi.decodeOptional(map['authType'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedAt: pulumi.decodeOptional(
        map['lastUpdatedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numberOfAssociatedServices: pulumi.decodeOptional(
        map['numberOfAssociatedServices'],
        pulumi.decodeInt,
      ),
      numberOfAssociatedVpcs: pulumi.decodeOptional(
        map['numberOfAssociatedVpcs'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceNetworkIdentifier: pulumi.decodeOptional(
        map['serviceNetworkIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
