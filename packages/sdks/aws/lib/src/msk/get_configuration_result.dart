// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConfiguration.
class const GetConfigurationResult({
  /// ARN of the configuration.
  final String? arn,

  /// Description of the configuration.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of Apache Kafka versions which can use this configuration.
  final List<String>? kafkaVersions,

  /// Latest revision of the configuration.
  final int? latestRevision,
  final String? name,
  final String? region,

  /// Contents of the server.properties file.
  final String? serverProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'kafkaVersions': ?kafkaVersions,
      'latestRevision': ?latestRevision,
      'name': ?name,
      'region': ?region,
      'serverProperties': ?serverProperties,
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
      kafkaVersions: pulumi.decodeOptional(
        map['kafkaVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      latestRevision: pulumi.decodeOptional(
        map['latestRevision'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serverProperties: pulumi.decodeOptional(
        map['serverProperties'],
        pulumi.decodeString,
      ),
    );
  }
}
