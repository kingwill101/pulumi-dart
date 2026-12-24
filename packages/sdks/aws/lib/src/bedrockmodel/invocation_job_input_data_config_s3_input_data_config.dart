// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InvocationJobInputDataConfigS3InputDataConfig({
  /// ID of the AWS account that owns the S3 bucket containing the input data.
  final pulumi.Input<String?>? s3BucketOwner,

  /// Format of the input data. Valid values: `JSONL`.
  final pulumi.Input<String?>? s3InputFormat,

  /// S3 location of the input data.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3BucketOwner': ?s3BucketOwner,
      's3InputFormat': ?s3InputFormat,
      's3Uri': s3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3BucketOwner: pulumi.decodeOptionalInput(
        map['s3BucketOwner'],
        pulumi.decodeString,
      ),
      s3InputFormat: pulumi.decodeOptionalInput(
        map['s3InputFormat'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
