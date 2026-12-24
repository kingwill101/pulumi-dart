// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGateway.
class const GetGatewayResult({
  /// ASN on the Amazon side of the connection.
  final String? amazonSideAsn,

  /// ARN of the gateway.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// AWS Account ID of the gateway.
  final String? ownerAccountId,

  /// A map of tags assigned to the gateway.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonSideAsn': ?amazonSideAsn,
      'arn': ?arn,
      'id': ?id,
      'name': ?name,
      'ownerAccountId': ?ownerAccountId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonSideAsn: pulumi.decodeOptional(
        map['amazonSideAsn'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeOptional(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
