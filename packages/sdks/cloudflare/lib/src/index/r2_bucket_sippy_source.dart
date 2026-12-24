// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const R2BucketSippySource({
  /// For `r2_bucket_sippy_provider: aws` or `r2_bucket_sippy_provider: s3`: Access Key ID of an IAM credential (ideally scoped to a single S3 bucket).
  final pulumi.Input<String?>? accessKeyId,

  /// For `r2_bucket_sippy_provider: azure`: Access key for the Azure Storage account. Mutually exclusive with sasToken.
  final pulumi.Input<String?>? accountKey,

  /// For `r2_bucket_sippy_provider: azure`: Name of the Azure Storage account.
  final pulumi.Input<String?>? accountName,

  /// For `r2_bucket_sippy_provider: aws`: Name of the AWS S3 bucket.
  final pulumi.Input<String?>? bucket,

  /// For `r2_bucket_sippy_provider: s3`: URL to the S3-compatible API of the bucket.
  final pulumi.Input<String?>? bucketUrl,

  /// For `r2_bucket_sippy_provider: gcs`: Client email of an IAM credential (ideally scoped to a single GCS bucket).
  final pulumi.Input<String?>? clientEmail,

  /// Available values: "aws", "gcs", "s3", "azure".
  final pulumi.Input<String?>? cloudProvider,

  /// For `r2_bucket_sippy_provider: azure`: Name of the Azure Blob Storage container.
  final pulumi.Input<String?>? container,

  /// For `r2_bucket_sippy_provider: gcs`: Private Key of an IAM credential (ideally scoped to a single GCS bucket).
  final pulumi.Input<String?>? privateKey,

  /// For `r2_bucket_sippy_provider: aws`: AWS region containing the source S3 bucket.
  final pulumi.Input<String?>? region,

  /// For `r2_bucket_sippy_provider: azure`: Shared Access Signature token for the Azure Storage account. Mutually exclusive with accountKey.
  final pulumi.Input<String?>? sasToken,

  /// For `r2_bucket_sippy_provider: aws` or `r2_bucket_sippy_provider: s3`: Secret Access Key of an IAM credential (ideally scoped to a single S3 bucket).
  final pulumi.Input<String?>? secretAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'accountKey': ?accountKey,
      'accountName': ?accountName,
      'bucket': ?bucket,
      'bucketUrl': ?bucketUrl,
      'clientEmail': ?clientEmail,
      'cloudProvider': ?cloudProvider,
      'container': ?container,
      'privateKey': ?privateKey,
      'region': ?region,
      'sasToken': ?sasToken,
      'secretAccessKey': ?secretAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeOptionalInput(
        map['accessKeyId'],
        pulumi.decodeString,
      ),
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      bucketUrl: pulumi.decodeOptionalInput(
        map['bucketUrl'],
        pulumi.decodeString,
      ),
      clientEmail: pulumi.decodeOptionalInput(
        map['clientEmail'],
        pulumi.decodeString,
      ),
      cloudProvider: pulumi.decodeOptionalInput(
        map['cloudProvider'],
        pulumi.decodeString,
      ),
      container: pulumi.decodeOptionalInput(
        map['container'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sasToken: pulumi.decodeOptionalInput(
        map['sasToken'],
        pulumi.decodeString,
      ),
      secretAccessKey: pulumi.decodeOptionalInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
