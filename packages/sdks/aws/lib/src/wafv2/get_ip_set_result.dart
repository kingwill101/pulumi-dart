// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIpSet.
class const GetIpSetResult({
  /// Array of strings that specifies zero or more IP addresses or blocks of IP addresses in Classless Inter-Domain Routing (CIDR) notation.
  final List<String>? addresses,

  /// ARN of the entity.
  final String? arn,

  /// Description of the set that helps with identification.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// IP address version of the set.
  final String? ipAddressVersion,
  final String? name,
  final String? region,
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': ?addresses,
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'ipAddressVersion': ?ipAddressVersion,
      'name': ?name,
      'region': ?region,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptional(
        map['addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddressVersion: pulumi.decodeOptional(
        map['ipAddressVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
