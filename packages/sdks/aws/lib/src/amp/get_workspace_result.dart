// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  /// Prometheus workspace alias.
  final String? alias,

  /// ARN of the Prometheus workspace.
  final String? arn,

  /// Creation date of the Prometheus workspace.
  final String? createdDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN of the KMS key used to encrypt data in the Prometheus workspace.
  final String? kmsKeyArn,

  /// Endpoint of the Prometheus workspace.
  final String? prometheusEndpoint,
  final String? region,

  /// Status of the Prometheus workspace.
  final String? status,

  /// Tags assigned to the resource.
  final Map<String, String>? tags,
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'arn': ?arn,
      'createdDate': ?createdDate,
      'id': ?id,
      'kmsKeyArn': ?kmsKeyArn,
      'prometheusEndpoint': ?prometheusEndpoint,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyArn: pulumi.decodeOptional(map['kmsKeyArn'], pulumi.decodeString),
      prometheusEndpoint: pulumi.decodeOptional(
        map['prometheusEndpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
