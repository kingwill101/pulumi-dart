// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetR2BucketSippySource({
  /// Name of the bucket on the provider (AWS, GCS only).
  required final pulumi.Input<String> bucket,

  /// S3-compatible URL (Generic S3-compatible providers only).
  required final pulumi.Input<String> bucketUrl,

  /// Name of the Azure Blob Storage container (Azure only).
  required final pulumi.Input<String> container,

  /// Available values: "aws", "gcs", "s3", "azure".
  required final pulumi.Input<String> r2BucketSippyProvider,

  /// Region where the bucket resides (AWS only).
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'bucketUrl': bucketUrl,
      'container': container,
      'r2BucketSippyProvider': r2BucketSippyProvider,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      bucketUrl: pulumi.decodeInput(map['bucketUrl'], pulumi.decodeString),
      container: pulumi.decodeInput(map['container'], pulumi.decodeString),
      r2BucketSippyProvider: pulumi.decodeInput(
        map['r2BucketSippyProvider'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
