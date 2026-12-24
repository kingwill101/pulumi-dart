// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmInferenceSpecificationContainerAdditionalS3DataSource({
  /// Compression type for the data. Allowed values are: `None` and `Gzip`.
  final pulumi.Input<String?>? compressionType,

  /// ETag of the S3 object.
  final pulumi.Input<String?>? etag,

  /// Type of additional S3 data.
  required final pulumi.Input<String> s3DataType,

  /// S3 or HTTPS URI for the additional data.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionType': ?compressionType,
      'etag': ?etag,
      's3DataType': s3DataType,
      's3Uri': s3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionType: pulumi.decodeOptionalInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      s3DataType: pulumi.decodeInput(map['s3DataType'], pulumi.decodeString),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
