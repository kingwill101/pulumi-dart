// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBotAlias.
class const GetBotAliasResult({
  /// ARN of the bot alias.
  final String? arn,
  final String? botName,

  /// Version of the bot that the alias points to.
  final String? botVersion,

  /// Checksum of the bot alias.
  final String? checksum,

  /// Date that the bot alias was created.
  final String? createdDate,

  /// Description of the alias.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date that the bot alias was updated. When you create a resource, the creation date and the last updated date are the same.
  final String? lastUpdatedDate,
  final String? name,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'botName': ?botName,
      'botVersion': ?botVersion,
      'checksum': ?checksum,
      'createdDate': ?createdDate,
      'description': ?description,
      'id': ?id,
      'lastUpdatedDate': ?lastUpdatedDate,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      botName: pulumi.decodeOptional(map['botName'], pulumi.decodeString),
      botVersion: pulumi.decodeOptional(map['botVersion'], pulumi.decodeString),
      checksum: pulumi.decodeOptional(map['checksum'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedDate: pulumi.decodeOptional(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
