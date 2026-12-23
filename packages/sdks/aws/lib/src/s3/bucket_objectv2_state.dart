// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'bucket_objectv2_override_provider.dart';

/// Input properties used for looking up and filtering BucketObjectv2 resources.
class BucketObjectv2State {
  /// [Canned ACL](https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl) to apply. Valid values are `private`, `public-read`, `public-read-write`, `aws-exec-read`, `authenticated-read`, `bucket-owner-read`, and `bucket-owner-full-control`.
  final pulumi.Input<String?>? acl;
  /// ARN of the object.
  final pulumi.Input<String?>? arn;
  /// Name of the bucket to put the file in. Alternatively, an [S3 access point](https://docs.aws.amazon.com/AmazonS3/latest/dev/using-access-points.html) ARN can be specified.
  final pulumi.Input<dynamic>? bucket;
  /// Whether or not to use [Amazon S3 Bucket Keys](https://docs.aws.amazon.com/AmazonS3/latest/dev/bucket-key.html) for SSE-KMS.
  final pulumi.Input<bool?>? bucketKeyEnabled;
  /// Caching behavior along the request/reply chain Read [w3c cacheControl](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9) for further details.
  final pulumi.Input<String?>? cacheControl;
  /// Algorithm used to create the checksum for the object. If a value is specified and the object is encrypted with KMS, you must have permission to use the `kms:Decrypt` action. Valid values: `CRC32`, `CRC32C`, `CRC64NVME`, `SHA1`, `SHA256`, `SHA512`. Validation also accepts `MD5`, `XXHASH64`, `XXHASH3`, and `XXHASH128`, but the AWS SDK for Go does not currently calculate these checksums for uploads.
  final pulumi.Input<String?>? checksumAlgorithm;
  /// Base64-encoded, 32-bit CRC32 checksum of the object.
  final pulumi.Input<String?>? checksumCrc32;
  /// Base64-encoded, 32-bit CRC32C checksum of the object.
  final pulumi.Input<String?>? checksumCrc32c;
  /// Base64-encoded, 64-bit CRC64NVME checksum of the object.
  final pulumi.Input<String?>? checksumCrc64nvme;
  /// Base64-encoded, 160-bit SHA-1 digest of the object.
  final pulumi.Input<String?>? checksumSha1;
  /// Base64-encoded, 256-bit SHA-256 digest of the object.
  final pulumi.Input<String?>? checksumSha256;
  /// Literal string value to use as the object content, which will be uploaded as UTF-8-encoded text.
  final pulumi.Input<String?>? content;
  /// Base64-encoded data that will be decoded and uploaded as raw bytes for the object content. This allows safely uploading non-UTF8 binary data, but is recommended only for small content such as the result of the `gzipbase64` function with small text strings. For larger objects, use `source` to stream the content from a disk file.
  final pulumi.Input<String?>? contentBase64;
  /// Presentational information for the object. Read [w3c contentDisposition](http://www.w3.org/Protocols/rfc2616/rfc2616-sec19.html#sec19.5.1) for further information.
  final pulumi.Input<String?>? contentDisposition;
  /// Content encodings that have been applied to the object and thus what decoding mechanisms must be applied to obtain the media-type referenced by the Content-Type header field. Read [w3c content encoding](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.11) for further information.
  final pulumi.Input<String?>? contentEncoding;
  /// Language the content is in e.g., en-US or en-GB.
  final pulumi.Input<String?>? contentLanguage;
  /// Standard MIME type describing the format of the object data, e.g., application/octet-stream. All Valid MIME Types are valid for this input.
  final pulumi.Input<String?>? contentType;
  /// Triggers updates when the value changes. This attribute is not compatible with KMS encryption, `kmsKeyId` or `serverSideEncryption = "aws:kms"`, also if an object is larger than 16 MB, the AWS Management Console will upload or copy that object as a Multipart Upload, and therefore the ETag will not be an MD5 digest (see `sourceHash` instead). The exported value is the ETag generated for the object: an MD5 sum of the object content for plaintext objects or objects encrypted with an AWS-managed key; for objects encrypted with a KMS key or created by the Multipart Upload or Part Copy operations, it is not an MD5 digest. See [Common Response Headers](https://docs.aws.amazon.com/AmazonS3/latest/API/RESTCommonResponseHeaders.html) for possible values.
  final pulumi.Input<String?>? etag;
  /// Whether to allow the object to be deleted by removing any legal hold on any object version. Default is `false`. This value should be set to `true` only if the bucket has S3 object lock enabled.
  final pulumi.Input<bool?>? forceDestroy;
  /// Name of the object once it is in the bucket.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? key;
  /// ARN of the KMS Key to use for object encryption. If the S3 Bucket has server-side encryption enabled, that value will automatically be used. If referencing the `aws.kms.Key` resource, use the `arn` attribute. If referencing the `aws.kms.Alias` data source or resource, use the `targetKeyArn` attribute. The provider will only perform drift detection if a configuration value is provided.
  final pulumi.Input<String?>? kmsKeyId;
  /// Map of keys/values to provision metadata (will be automatically prefixed by `x-amz-meta-`, note that only lowercase label are currently supported by the AWS Go API).
  final pulumi.Input<Map<String, String>?>? metadata;
  /// Event hold status to apply to this object. Valid values are `ON` and `OFF`. Requires `objectLockMode`.
  final pulumi.Input<String?>? objectLockEventHold;
  /// Number of days the object remains protected after its event hold is released. Valid values are between `1` and `36500`. Conflicts with `objectLockEventHoldDurationYears`.
  final pulumi.Input<int?>? objectLockEventHoldDurationDays;
  /// Number of years the object remains protected after its event hold is released. Valid values are between `1` and `100`. Conflicts with `objectLockEventHoldDurationDays`.
  final pulumi.Input<int?>? objectLockEventHoldDurationYears;
  /// [Legal hold](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-legal-holds) status that you want to apply to the specified object. Valid values are `ON` and `OFF`.
  final pulumi.Input<String?>? objectLockLegalHoldStatus;
  /// Object lock [retention mode](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-retention-modes) that you want to apply to this object. Valid values are `GOVERNANCE` and `COMPLIANCE`.
  final pulumi.Input<String?>? objectLockMode;
  /// Date and time, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8), when this object's object lock will [expire](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-retention-periods).
  final pulumi.Input<String?>? objectLockRetainUntilDate;
  /// Override provider-level configuration options. See `overrideProvider` Block below for more details.
  final pulumi.Input<BucketObjectv2OverrideProvider?>? overrideProvider;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Server-side encryption of the object in S3. Valid values are `"AES256"`, `"aws:kms"`, `"aws:kms:dsse"`, and `"aws:fsx"`.
  final pulumi.Input<String?>? serverSideEncryption;
  /// Path to a file that will be read and uploaded as raw bytes for the object content.
  final pulumi.Input<dynamic>? source;
  /// Triggers updates like `etag` but useful to address `etag` encryption limitations. (The value is only stored in state and not saved by AWS.)
  final pulumi.Input<String?>? sourceHash;
  /// [Storage Class](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutObject.html#AmazonS3-PutObject-request-header-StorageClass) for the object. Defaults to "`STANDARD`".
  final pulumi.Input<String?>? storageClass;
  /// Map of tags to assign to the object. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;
  /// Unique version ID value for the object, if bucket versioning is enabled.
  final pulumi.Input<String?>? versionId;
  /// Target URL for [website redirect](http://docs.aws.amazon.com/AmazonS3/latest/dev/how-to-page-redirect.html).
  ///
  /// &gt; **NOTE:** While an event hold is active, S3 reports `objectLockRetainUntilDate` as the later of the configured date and the current time plus the event hold duration, advancing it as time passes, and freezes it when the hold is released. A configured date is therefore a minimum rather than an exact value, and is optional. Once an event hold is in effect, whether configured or inherited from the bucket's `defaultEventHold`, a configured date that the reported date has already passed is ignored — including after release — so the date can be raised but not lowered through this resource. Omit the duration arguments when setting `objectLockEventHold` to `OFF`. Objects created in a bucket with a `defaultEventHold` inherit an active event hold even when these arguments are not configured.
  ///
  /// &gt; **Note:** If no content is provided through `source`, `content` or `contentBase64`, then the object will be empty.
  ///
  /// &gt; **Note:** If you specify `contentEncoding` you are responsible for encoding the body appropriately. `source`, `content`, and `contentBase64` all expect already encoded/compressed bytes.
  ///
  /// &gt; **Note:** The provider ignores all leading `/`s in the object's `key` and treats multiple `/`s in the rest of the object's `key` as a single `/`, so values of `/index.html` and `index.html` correspond to the same S3 object as do `first//second///third//` and `first/second/third/`.
  final pulumi.Input<String?>? websiteRedirect;

  /// Creates a new [BucketObjectv2State].
  /// [acl] [Canned ACL](https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl) to apply. Valid values are `private`, `public-read`, `public-read-write`, `aws-exec-read`, `authenticated-read`, `bucket-owner-read`, and `bucket-owner-full-control`.
  /// [arn] ARN of the object.
  /// [bucket] Name of the bucket to put the file in. Alternatively, an [S3 access point](https://docs.aws.amazon.com/AmazonS3/latest/dev/using-access-points.html) ARN can be specified.
  /// [bucketKeyEnabled] Whether or not to use [Amazon S3 Bucket Keys](https://docs.aws.amazon.com/AmazonS3/latest/dev/bucket-key.html) for SSE-KMS.
  /// [cacheControl] Caching behavior along the request/reply chain Read [w3c cacheControl](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9) for further details.
  /// [checksumAlgorithm] Algorithm used to create the checksum for the object. If a value is specified and the object is encrypted with KMS, you must have permission to use the `kms:Decrypt` action. Valid values: `CRC32`, `CRC32C`, `CRC64NVME`, `SHA1`, `SHA256`, `SHA512`. Validation also accepts `MD5`, `XXHASH64`, `XXHASH3`, and `XXHASH128`, but the AWS SDK for Go does not currently calculate these checksums for uploads.
  /// [checksumCrc32] Base64-encoded, 32-bit CRC32 checksum of the object.
  /// [checksumCrc32c] Base64-encoded, 32-bit CRC32C checksum of the object.
  /// [checksumCrc64nvme] Base64-encoded, 64-bit CRC64NVME checksum of the object.
  /// [checksumSha1] Base64-encoded, 160-bit SHA-1 digest of the object.
  /// [checksumSha256] Base64-encoded, 256-bit SHA-256 digest of the object.
  /// [content] Literal string value to use as the object content, which will be uploaded as UTF-8-encoded text.
  /// [contentBase64] Base64-encoded data that will be decoded and uploaded as raw bytes for the object content. This allows safely uploading non-UTF8 binary data, but is recommended only for small content such as the result of the `gzipbase64` function with small text strings. For larger objects, use `source` to stream the content from a disk file.
  /// [contentDisposition] Presentational information for the object. Read [w3c contentDisposition](http://www.w3.org/Protocols/rfc2616/rfc2616-sec19.html#sec19.5.1) for further information.
  /// [contentEncoding] Content encodings that have been applied to the object and thus what decoding mechanisms must be applied to obtain the media-type referenced by the Content-Type header field. Read [w3c content encoding](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.11) for further information.
  /// [contentLanguage] Language the content is in e.g., en-US or en-GB.
  /// [contentType] Standard MIME type describing the format of the object data, e.g., application/octet-stream. All Valid MIME Types are valid for this input.
  /// [etag] Triggers updates when the value changes. This attribute is not compatible with KMS encryption, `kmsKeyId` or `serverSideEncryption = "aws:kms"`, also if an object is larger than 16 MB, the AWS Management Console will upload or copy that object as a Multipart Upload, and therefore the ETag will not be an MD5 digest (see `sourceHash` instead). The exported value is the ETag generated for the object: an MD5 sum of the object content for plaintext objects or objects encrypted with an AWS-managed key; for objects encrypted with a KMS key or created by the Multipart Upload or Part Copy operations, it is not an MD5 digest. See [Common Response Headers](https://docs.aws.amazon.com/AmazonS3/latest/API/RESTCommonResponseHeaders.html) for possible values.
  /// [forceDestroy] Whether to allow the object to be deleted by removing any legal hold on any object version. Default is `false`. This value should be set to `true` only if the bucket has S3 object lock enabled.
  /// [key] Name of the object once it is in the bucket.
  /// [kmsKeyId] ARN of the KMS Key to use for object encryption. If the S3 Bucket has server-side encryption enabled, that value will automatically be used. If referencing the `aws.kms.Key` resource, use the `arn` attribute. If referencing the `aws.kms.Alias` data source or resource, use the `targetKeyArn` attribute. The provider will only perform drift detection if a configuration value is provided.
  /// [metadata] Map of keys/values to provision metadata (will be automatically prefixed by `x-amz-meta-`, note that only lowercase label are currently supported by the AWS Go API).
  /// [objectLockEventHold] Event hold status to apply to this object. Valid values are `ON` and `OFF`. Requires `objectLockMode`.
  /// [objectLockEventHoldDurationDays] Number of days the object remains protected after its event hold is released. Valid values are between `1` and `36500`. Conflicts with `objectLockEventHoldDurationYears`.
  /// [objectLockEventHoldDurationYears] Number of years the object remains protected after its event hold is released. Valid values are between `1` and `100`. Conflicts with `objectLockEventHoldDurationDays`.
  /// [objectLockLegalHoldStatus] [Legal hold](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-legal-holds) status that you want to apply to the specified object. Valid values are `ON` and `OFF`.
  /// [objectLockMode] Object lock [retention mode](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-retention-modes) that you want to apply to this object. Valid values are `GOVERNANCE` and `COMPLIANCE`.
  /// [objectLockRetainUntilDate] Date and time, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8), when this object's object lock will [expire](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-retention-periods).
  /// [overrideProvider] Override provider-level configuration options. See `overrideProvider` Block below for more details.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [serverSideEncryption] Server-side encryption of the object in S3. Valid values are `"AES256"`, `"aws:kms"`, `"aws:kms:dsse"`, and `"aws:fsx"`.
  /// [source] Path to a file that will be read and uploaded as raw bytes for the object content.
  /// [sourceHash] Triggers updates like `etag` but useful to address `etag` encryption limitations. (The value is only stored in state and not saved by AWS.)
  /// [storageClass] [Storage Class](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutObject.html#AmazonS3-PutObject-request-header-StorageClass) for the object. Defaults to "`STANDARD`".
  /// [tags] Map of tags to assign to the object. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  /// [versionId] Unique version ID value for the object, if bucket versioning is enabled.
  /// [websiteRedirect] Target URL for [website redirect](http://docs.aws.amazon.com/AmazonS3/latest/dev/how-to-page-redirect.html).
  const BucketObjectv2State({
    this.acl,
    this.arn,
    this.bucket,
    this.bucketKeyEnabled,
    this.cacheControl,
    this.checksumAlgorithm,
    this.checksumCrc32,
    this.checksumCrc32c,
    this.checksumCrc64nvme,
    this.checksumSha1,
    this.checksumSha256,
    this.content,
    this.contentBase64,
    this.contentDisposition,
    this.contentEncoding,
    this.contentLanguage,
    this.contentType,
    this.etag,
    this.forceDestroy,
    this.key,
    this.kmsKeyId,
    this.metadata,
    this.objectLockEventHold,
    this.objectLockEventHoldDurationDays,
    this.objectLockEventHoldDurationYears,
    this.objectLockLegalHoldStatus,
    this.objectLockMode,
    this.objectLockRetainUntilDate,
    this.overrideProvider,
    this.region,
    this.serverSideEncryption,
    this.source,
    this.sourceHash,
    this.storageClass,
    this.tags,
    this.tagsAll,
    this.versionId,
    this.websiteRedirect,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acl': ?acl,
      'arn': ?arn,
      'bucket': ?bucket,
      'bucketKeyEnabled': ?bucketKeyEnabled,
      'cacheControl': ?cacheControl,
      'checksumAlgorithm': ?checksumAlgorithm,
      'checksumCrc32': ?checksumCrc32,
      'checksumCrc32c': ?checksumCrc32c,
      'checksumCrc64nvme': ?checksumCrc64nvme,
      'checksumSha1': ?checksumSha1,
      'checksumSha256': ?checksumSha256,
      'content': ?content,
      'contentBase64': ?contentBase64,
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLanguage': ?contentLanguage,
      'contentType': ?contentType,
      'etag': ?etag,
      'forceDestroy': ?forceDestroy,
      'key': ?key,
      'kmsKeyId': ?kmsKeyId,
      'metadata': ?metadata,
      'objectLockEventHold': ?objectLockEventHold,
      'objectLockEventHoldDurationDays': ?objectLockEventHoldDurationDays,
      'objectLockEventHoldDurationYears': ?objectLockEventHoldDurationYears,
      'objectLockLegalHoldStatus': ?objectLockLegalHoldStatus,
      'objectLockMode': ?objectLockMode,
      'objectLockRetainUntilDate': ?objectLockRetainUntilDate,
      'overrideProvider': ?pulumi.Input.mapOptionalInputValue<BucketObjectv2OverrideProvider, Map<String, dynamic>>(overrideProvider, (value) => value.toMap()),
      'region': ?region,
      'serverSideEncryption': ?serverSideEncryption,
      'source': ?source,
      'sourceHash': ?sourceHash,
      'storageClass': ?storageClass,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'versionId': ?versionId,
      'websiteRedirect': ?websiteRedirect,
    };
  }

  factory BucketObjectv2State.fromMap(Map<String, dynamic> map) {
    return BucketObjectv2State(
      acl: (() { final guardedValue = map['acl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      bucket: (() { final guardedValue = map['bucket']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue); })(),
      bucketKeyEnabled: (() { final guardedValue = map['bucketKeyEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      cacheControl: (() { final guardedValue = map['cacheControl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      checksumAlgorithm: (() { final guardedValue = map['checksumAlgorithm']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      checksumCrc32: (() { final guardedValue = map['checksumCrc32']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      checksumCrc32c: (() { final guardedValue = map['checksumCrc32c']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      checksumCrc64nvme: (() { final guardedValue = map['checksumCrc64nvme']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      checksumSha1: (() { final guardedValue = map['checksumSha1']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      checksumSha256: (() { final guardedValue = map['checksumSha256']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      content: (() { final guardedValue = map['content']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      contentBase64: (() { final guardedValue = map['contentBase64']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      contentDisposition: (() { final guardedValue = map['contentDisposition']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      contentEncoding: (() { final guardedValue = map['contentEncoding']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      contentLanguage: (() { final guardedValue = map['contentLanguage']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      contentType: (() { final guardedValue = map['contentType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      etag: (() { final guardedValue = map['etag']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      forceDestroy: (() { final guardedValue = map['forceDestroy']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      key: (() { final guardedValue = map['key']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      kmsKeyId: (() { final guardedValue = map['kmsKeyId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      metadata: (() { final guardedValue = map['metadata']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      objectLockEventHold: (() { final guardedValue = map['objectLockEventHold']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      objectLockEventHoldDurationDays: (() { final guardedValue = map['objectLockEventHoldDurationDays']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      objectLockEventHoldDurationYears: (() { final guardedValue = map['objectLockEventHoldDurationYears']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      objectLockLegalHoldStatus: (() { final guardedValue = map['objectLockLegalHoldStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      objectLockMode: (() { final guardedValue = map['objectLockMode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      objectLockRetainUntilDate: (() { final guardedValue = map['objectLockRetainUntilDate']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      overrideProvider: (() { final guardedValue = map['overrideProvider']; if (guardedValue == null) return null; return pulumi.Input.fromValue(BucketObjectv2OverrideProvider.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      serverSideEncryption: (() { final guardedValue = map['serverSideEncryption']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      source: (() { final guardedValue = map['source']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue); })(),
      sourceHash: (() { final guardedValue = map['sourceHash']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      storageClass: (() { final guardedValue = map['storageClass']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      tagsAll: (() { final guardedValue = map['tagsAll']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      versionId: (() { final guardedValue = map['versionId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      websiteRedirect: (() { final guardedValue = map['websiteRedirect']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
