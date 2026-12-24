// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of S3Location
class const S3LocationResponse({
  /// The name of the S3 bucket where the OpenAPI file is stored.
  final pulumi.Input<String?>? bucket,

  /// The Amazon S3 ETag (a file checksum) of the OpenAPI file. If you don't specify a value, API Gateway skips ETag validation of your OpenAPI file.
  final pulumi.Input<String?>? eTag,

  /// The file name of the OpenAPI file (Amazon S3 object name).
  final pulumi.Input<String?>? key,

  /// For versioning-enabled buckets, a specific version of the OpenAPI file.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'eTag': ?eTag,
      'key': ?key,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
