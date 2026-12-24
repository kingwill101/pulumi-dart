// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Destination
class const DestinationResponse({
  /// The account ID that owns the destination S3 bucket. If no account ID is provided, the owner is not validated before exporting data.   Although this value is optional, we strongly recommend that you set it to help prevent problems if the destination bucket ownership changes.
  final pulumi.Input<String?>? bucketAccountId,

  /// The Amazon Resource Name (ARN) of the bucket to which data is exported.
  final pulumi.Input<String?>? bucketArn,

  /// Specifies the file format used when exporting data to Amazon S3.  *Allowed values*: ``CSV`` | ``ORC`` | ``Parquet``
  final pulumi.Input<String?>? format,

  /// The prefix to use when exporting data. The prefix is prepended to all results.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketAccountId': ?bucketAccountId,
      'bucketArn': ?bucketArn,
      'format': ?format,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketAccountId: pulumi.decodeOptionalInput(
        map['bucketAccountId'],
        pulumi.decodeString,
      ),
      bucketArn: pulumi.decodeOptionalInput(
        map['bucketArn'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
