// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchemaSourceS3({
  /// Account ID of the S3 bucket owner.
  final pulumi.Input<String?>? bucketOwnerAccountId,

  /// S3 URI where the schema is stored.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketOwnerAccountId': ?bucketOwnerAccountId,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketOwnerAccountId: pulumi.decodeOptionalInput(
        map['bucketOwnerAccountId'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
