// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkerConfiguration.
class const GetWorkerConfigurationResult({
  /// the ARN of the worker configuration.
  final String? arn,

  /// a summary description of the worker configuration.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// an ID of the latest successfully created revision of the worker configuration.
  final int? latestRevision,
  final String? name,

  /// contents of connect-distributed.properties file.
  final String? propertiesFileContent,
  final String? region,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'latestRevision': ?latestRevision,
      'name': ?name,
      'propertiesFileContent': ?propertiesFileContent,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latestRevision: pulumi.decodeOptional(
        map['latestRevision'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      propertiesFileContent: pulumi.decodeOptional(
        map['propertiesFileContent'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
