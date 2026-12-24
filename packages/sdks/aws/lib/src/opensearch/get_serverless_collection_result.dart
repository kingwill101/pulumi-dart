// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServerlessCollection.
class const GetServerlessCollectionResult({
  /// ARN of the collection.
  final String? arn,

  /// Collection-specific endpoint used to submit index, search, and data upload requests to an OpenSearch Serverless collection.
  final String? collectionEndpoint,

  /// Date the Collection was created.
  final String? createdDate,

  /// Collection-specific endpoint used to access OpenSearch Dashboards.
  final String? dashboardEndpoint,

  /// Description of the collection.
  final String? description,

  /// Failure code associated with the collection.
  final String? failureCode,

  /// Failure message associated with the collection.
  final String? failureMessage,
  final String? id,

  /// ARN of the Amazon Web Services KMS key used to encrypt the collection.
  final String? kmsKeyArn,

  /// Date the Collection was last modified.
  final String? lastModifiedDate,
  final String? name,
  final String? region,

  /// Whether standby replicas should be used for a collection.
  final String? standbyReplicas,

  /// Map of tags assigned to the collection.
  final Map<String, String>? tags,

  /// Type of collection.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'collectionEndpoint': ?collectionEndpoint,
      'createdDate': ?createdDate,
      'dashboardEndpoint': ?dashboardEndpoint,
      'description': ?description,
      'failureCode': ?failureCode,
      'failureMessage': ?failureMessage,
      'id': ?id,
      'kmsKeyArn': ?kmsKeyArn,
      'lastModifiedDate': ?lastModifiedDate,
      'name': ?name,
      'region': ?region,
      'standbyReplicas': ?standbyReplicas,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      collectionEndpoint: pulumi.decodeOptional(
        map['collectionEndpoint'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      dashboardEndpoint: pulumi.decodeOptional(
        map['dashboardEndpoint'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      failureCode: pulumi.decodeOptional(
        map['failureCode'],
        pulumi.decodeString,
      ),
      failureMessage: pulumi.decodeOptional(
        map['failureMessage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyArn: pulumi.decodeOptional(map['kmsKeyArn'], pulumi.decodeString),
      lastModifiedDate: pulumi.decodeOptional(
        map['lastModifiedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      standbyReplicas: pulumi.decodeOptional(
        map['standbyReplicas'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
