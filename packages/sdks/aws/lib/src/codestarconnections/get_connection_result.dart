// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConnection.
class const GetConnectionResult({
  final String? arn,

  /// CodeStar Connection status. Possible values are `PENDING`, `AVAILABLE` and `ERROR`.
  final String? connectionStatus,

  /// ARN of the host associated with the connection.
  final String? hostArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the CodeStar Connection. The name is unique in the calling AWS account.
  final String? name,

  /// Name of the external provider where your third-party code repository is configured. Possible values are `Bitbucket`, `GitHub` and `GitLab`. For connections to GitHub Enterprise Server or GitLab Self-Managed instances, you must create an aws.codestarconnections.Host resource and use `hostArn` instead.
  final String? providerType,
  final String? region,

  /// Map of key-value resource tags to associate with the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'connectionStatus': ?connectionStatus,
      'hostArn': ?hostArn,
      'id': ?id,
      'name': ?name,
      'providerType': ?providerType,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      connectionStatus: pulumi.decodeOptional(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      hostArn: pulumi.decodeOptional(map['hostArn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providerType: pulumi.decodeOptional(
        map['providerType'],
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
