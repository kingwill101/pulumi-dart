// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentAgentActionGroupApiSchemaS3({
  /// Name of the S3 bucket.
  final pulumi.Input<String?>? s3BucketName,

  /// S3 object key containing the resource.
  final pulumi.Input<String?>? s3ObjectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3BucketName': ?s3BucketName,
      's3ObjectKey': ?s3ObjectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3BucketName: pulumi.decodeOptionalInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3ObjectKey: pulumi.decodeOptionalInput(
        map['s3ObjectKey'],
        pulumi.decodeString,
      ),
    );
  }
}
