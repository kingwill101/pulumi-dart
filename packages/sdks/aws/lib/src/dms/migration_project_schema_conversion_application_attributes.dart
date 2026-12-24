// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrationProjectSchemaConversionApplicationAttributes({
  /// S3 bucket path that the application uses for exporting assessment reports.
  final pulumi.Input<String?>? s3BucketPath,

  /// ARN of the IAM role the application uses to access its S3 bucket.
  final pulumi.Input<String?>? s3BucketRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3BucketPath': ?s3BucketPath,
      's3BucketRoleArn': ?s3BucketRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3BucketPath: pulumi.decodeOptionalInput(
        map['s3BucketPath'],
        pulumi.decodeString,
      ),
      s3BucketRoleArn: pulumi.decodeOptionalInput(
        map['s3BucketRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
