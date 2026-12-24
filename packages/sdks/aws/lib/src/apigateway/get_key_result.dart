// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKey.
class const GetKeyResult({
  /// ARN of the API Key.
  final String? arn,

  /// Date and time when the API Key was created.
  final String? createdDate,

  /// Amazon Web Services Marketplace customer identifier, when integrating with the Amazon Web Services SaaS Marketplace.
  final String? customerId,

  /// Description of the API Key.
  final String? description,

  /// Whether the API Key is enabled.
  final bool? enabled,
  final String? id,

  /// Date and time when the API Key was last updated.
  final String? lastUpdatedDate,

  /// Set to the name of the API Key.
  final String? name,
  final String? region,

  /// Map of tags for the resource.
  final Map<String, String>? tags,

  /// Set to the value of the API Key.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdDate': ?createdDate,
      'customerId': ?customerId,
      'description': ?description,
      'enabled': ?enabled,
      'id': ?id,
      'lastUpdatedDate': ?lastUpdatedDate,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      customerId: pulumi.decodeOptional(map['customerId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedDate: pulumi.decodeOptional(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
