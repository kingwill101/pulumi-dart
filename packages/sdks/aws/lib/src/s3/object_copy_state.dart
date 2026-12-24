// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_copy_grant.dart';
import 'object_copy_override_provider.dart';

/// Input properties used for looking up and filtering ObjectCopy resources.
class const ObjectCopyState({
  /// [Canned ACL](https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl) to apply. Valid values are `private`, `public-read`, `public-read-write`, `authenticated-read`, `aws-exec-read`, `bucket-owner-read`, and `bucket-owner-full-control`. Conflicts with `grant`.
  final pulumi.Input<String?>? acl,

  /// ARN of the object.
  final pulumi.Input<String?>? arn,

  /// Name of the bucket to put the file in.
  final pulumi.Input<String?>? bucket,

  /// Whether to use an S3 Bucket Key for object encryption with server-side encryption using KMS (SSE-KMS).
  final pulumi.Input<bool?>? bucketKeyEnabled,

  /// Caching behavior along the request/reply chain. Read [w3c cacheControl](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9) for further details.
  final pulumi.Input<String?>? cacheControl,

  /// Algorithm used to create the checksum for the object. If a value is specified and the object is encrypted with KMS, you must have permission to use the `kms:Decrypt` action. Valid values: `CRC32`, `CRC32C`, `CRC64NVME`, `SHA1`, `SHA256`, `SHA512`, `MD5`, `XXHASH64`, `XXHASH3`, `XXHASH128`.
  final pulumi.Input<String?>? checksumAlgorithm,

  /// Base64-encoded, 32-bit CRC32 checksum of the object.
  final pulumi.Input<String?>? checksumCrc32,

  /// Base64-encoded, 32-bit CRC32C checksum of the object.
  final pulumi.Input<String?>? checksumCrc32c,

  /// Base64-encoded, 64-bit CRC64NVME checksum of the object.
  final pulumi.Input<String?>? checksumCrc64nvme,

  /// Base64-encoded, 160-bit SHA-1 digest of the object.
  final pulumi.Input<String?>? checksumSha1,

  /// Base64-encoded, 256-bit SHA-256 digest of the object.
  final pulumi.Input<String?>? checksumSha256,

  /// Presentational information for the object. Read [w3c contentDisposition](http://www.w3.org/Protocols/rfc2616/rfc2616-sec19.html#sec19.5.1) for further information.
  final pulumi.Input<String?>? contentDisposition,

  /// Content encodings that have been applied to the object and thus what decoding mechanisms must be applied to obtain the media-type referenced by the Content-Type header field. Read [w3c content encoding](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.11) for further information.
  final pulumi.Input<String?>? contentEncoding,

  /// Language the content is in e.g., en-US or en-GB.
  final pulumi.Input<String?>? contentLanguage,

  /// Standard MIME type describing the format of the object data, e.g., `application/octet-stream`. All Valid MIME Types are valid for this input.
  final pulumi.Input<String?>? contentType,

  /// Copies the object if its entity tag (ETag) matches the specified tag.
  final pulumi.Input<String?>? copyIfMatch,

  /// Copies the object if it has been modified since the specified time, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? copyIfModifiedSince,

  /// Copies the object if its entity tag (ETag) is different than the specified ETag.
  final pulumi.Input<String?>? copyIfNoneMatch,

  /// Copies the object if it hasn't been modified since the specified time, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? copyIfUnmodifiedSince,

  /// Algorithm to use when encrypting the object (for example, AES256).
  final pulumi.Input<String?>? customerAlgorithm,

  /// Customer-provided encryption key for Amazon S3 to use in encrypting data. This value is used to store the object and then it is discarded; Amazon S3 does not store the encryption key. The key must be appropriate for use with the algorithm specified in the x-amz-server-side-encryption-customer-algorithm header.
  final pulumi.Input<String?>? customerKey,

  /// 128-bit MD5 digest of the encryption key according to RFC 1321. Amazon S3 uses this header for a message integrity check to ensure that the encryption key was transmitted without error.
  final pulumi.Input<String?>? customerKeyMd5,

  /// ETag generated for the object (an MD5 sum of the object content). For plaintext objects or objects encrypted with an AWS-managed key, the hash is an MD5 digest of the object data. For objects encrypted with a KMS key or objects created by either the Multipart Upload or Part Copy operation, the hash is not an MD5 digest, regardless of the method of encryption. More information on possible values can be found on [Common Response Headers](https://docs.aws.amazon.com/AmazonS3/latest/API/RESTCommonResponseHeaders.html).
  final pulumi.Input<String?>? etag,

  /// Account ID of the expected destination bucket owner. If the destination bucket is owned by a different account, the request will fail with an HTTP 403 (Access Denied) error.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Account ID of the expected source bucket owner. If the source bucket is owned by a different account, the request will fail with an HTTP 403 (Access Denied) error.
  final pulumi.Input<String?>? expectedSourceBucketOwner,

  /// If the object expiration is configured, this attribute will be set.
  final pulumi.Input<String?>? expiration,

  /// Date and time at which the object is no longer cacheable, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? expires,

  /// Allow the object to be deleted by removing any legal hold on any object version. Default is `false`. This value should be set to `true` only if the bucket has S3 object lock enabled.
  final pulumi.Input<bool?>? forceDestroy,

  /// Configuration block for header grants. Documented below. Conflicts with `acl`.
  final pulumi.Input<List<ObjectCopyGrant>?>? grants,

  /// Name of the object once it is in the bucket.
  final pulumi.Input<String?>? key,

  /// AWS KMS Encryption Context to use for object encryption. The value is a base64-encoded UTF-8 string holding JSON with the encryption context key-value pairs.
  final pulumi.Input<String?>? kmsEncryptionContext,

  /// AWS KMS Key ARN to use for object encryption. This value is a fully qualified **ARN** of the KMS Key. If using `aws.kms.Key`, use the exported `arn` attribute: `kmsKeyId = aws_kms_key.foo.arn`
  final pulumi.Input<String?>? kmsKeyId,

  /// Returns the date that the object was last modified, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? lastModified,

  /// Map of keys/values to provision metadata (will be automatically prefixed by `x-amz-meta-`, note that only lowercase label are currently supported by the AWS Go API).
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Whether the metadata is copied from the source object or replaced with metadata provided in the request. Valid values are `COPY` and `REPLACE`.
  final pulumi.Input<String?>? metadataDirective,

  /// [Event hold](https://docs.aws.amazon.com/AmazonS3/latest/userguide/object-lock-overview.html) status to apply to this object. Valid values are `ON` and `OFF`. Requires `objectLockMode`. An event hold duration must not be set while this is `OFF`.
  final pulumi.Input<String?>? objectLockEventHold,

  /// Number of days the object remains protected after its event hold is released. Valid values are between `1` and `36500`. Conflicts with `objectLockEventHoldDurationYears`.
  final pulumi.Input<int?>? objectLockEventHoldDurationDays,

  /// Number of years the object remains protected after its event hold is released. Valid values are between `1` and `100`. Conflicts with `objectLockEventHoldDurationDays`.
  final pulumi.Input<int?>? objectLockEventHoldDurationYears,

  /// [Legal hold](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-legal-holds) status to apply to the specified object. Valid values are `ON` and `OFF`.
  final pulumi.Input<String?>? objectLockLegalHoldStatus,

  /// Object lock [retention mode](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-retention-modes) that you want to apply to this object. Valid values are `GOVERNANCE` and `COMPLIANCE`.
  final pulumi.Input<String?>? objectLockMode,

  /// Date and time, in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8), when this object's object lock will [expire](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-retention-periods).
  final pulumi.Input<String?>? objectLockRetainUntilDate,
  final pulumi.Input<ObjectCopyOverrideProvider?>? overrideProvider,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// If present, indicates that the requester was successfully charged for the request.
  final pulumi.Input<bool?>? requestCharged,

  /// Confirms that the requester knows that they will be charged for the request. Bucket owners need not specify this parameter in their requests. For information about downloading objects from requester pays buckets, see Downloading Objects in Requestor Pays Buckets (https://docs.aws.amazon.com/AmazonS3/latest/dev/ObjectsinRequesterPaysBuckets.html) in the Amazon S3 Developer Guide. If included, the only valid value is `requester`.
  final pulumi.Input<String?>? requestPayer,

  /// Server-side encryption of the object in S3. Valid values are `AES256` and `aws:kms`.
  final pulumi.Input<String?>? serverSideEncryption,

  /// Source object for the copy operation. You specify the value in one of two formats. For objects not accessed through an access point, specify the name of the source bucket and the key of the source object, separated by a slash (`/`). For example, `testbucket/test1.json`. For objects accessed through access points, specify the ARN of the object as accessed through the access point, in the format `arn:aws:s3:&lt;Region&gt;:&lt;account-id&gt;:accesspoint/&lt;access-point-name&gt;/object/&lt;key&gt;`. For example, `arn:aws:s3:us-west-2:9999912999:accesspoint/my-access-point/object/testbucket/test1.json`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? source,

  /// Algorithm to use when decrypting the source object (for example, AES256).
  final pulumi.Input<String?>? sourceCustomerAlgorithm,

  /// Customer-provided encryption key for Amazon S3 to use to decrypt the source object. The encryption key provided in this header must be one that was used when the source object was created.
  final pulumi.Input<String?>? sourceCustomerKey,

  /// 128-bit MD5 digest of the encryption key according to RFC 1321. Amazon S3 uses this header for a message integrity check to ensure that the encryption key was transmitted without error.
  final pulumi.Input<String?>? sourceCustomerKeyMd5,

  /// Version of the copied object in the source bucket.
  final pulumi.Input<String?>? sourceVersionId,

  /// Desired [storage class](https://docs.aws.amazon.com/AmazonS3/latest/API/API_CopyObject.html#AmazonS3-CopyObject-request-header-StorageClass) for the object. Defaults to `STANDARD`.
  final pulumi.Input<String?>? storageClass,

  /// Whether the object tag-set is copied from the source object or replaced with tag-set provided in the request. Valid values are `COPY` and `REPLACE`.
  final pulumi.Input<String?>? taggingDirective,

  /// Map of tags to assign to the object. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Version ID of the newly created copy.
  final pulumi.Input<String?>? versionId,

  /// Target URL for [website redirect](http://docs.aws.amazon.com/AmazonS3/latest/dev/how-to-page-redirect.html).
  ///
  /// &gt; **NOTE:** While an event hold is active, S3 advances `objectLockRetainUntilDate` and freezes it on release. A configured date is a minimum rather than an exact value: once an event hold is in effect, whether configured or inherited from the bucket's `defaultEventHold`, a configured date that the reported date has already passed is ignored, including after release.
  final pulumi.Input<String?>? websiteRedirect,
}) {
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
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLanguage': ?contentLanguage,
      'contentType': ?contentType,
      'copyIfMatch': ?copyIfMatch,
      'copyIfModifiedSince': ?copyIfModifiedSince,
      'copyIfNoneMatch': ?copyIfNoneMatch,
      'copyIfUnmodifiedSince': ?copyIfUnmodifiedSince,
      'customerAlgorithm': ?customerAlgorithm,
      'customerKey': ?customerKey,
      'customerKeyMd5': ?customerKeyMd5,
      'etag': ?etag,
      'expectedBucketOwner': ?expectedBucketOwner,
      'expectedSourceBucketOwner': ?expectedSourceBucketOwner,
      'expiration': ?expiration,
      'expires': ?expires,
      'forceDestroy': ?forceDestroy,
      'grants':
          ?pulumi.Input.mapOptionalInputValue<
            List<ObjectCopyGrant>,
            List<Map<String, dynamic>>
          >(
            grants,
            (value) =>
                pulumi.Input.encodeList<ObjectCopyGrant, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'key': ?key,
      'kmsEncryptionContext': ?kmsEncryptionContext,
      'kmsKeyId': ?kmsKeyId,
      'lastModified': ?lastModified,
      'metadata': ?metadata,
      'metadataDirective': ?metadataDirective,
      'objectLockEventHold': ?objectLockEventHold,
      'objectLockEventHoldDurationDays': ?objectLockEventHoldDurationDays,
      'objectLockEventHoldDurationYears': ?objectLockEventHoldDurationYears,
      'objectLockLegalHoldStatus': ?objectLockLegalHoldStatus,
      'objectLockMode': ?objectLockMode,
      'objectLockRetainUntilDate': ?objectLockRetainUntilDate,
      'overrideProvider':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectCopyOverrideProvider,
            Map<String, dynamic>
          >(overrideProvider, (value) => value.toMap()),
      'region': ?region,
      'requestCharged': ?requestCharged,
      'requestPayer': ?requestPayer,
      'serverSideEncryption': ?serverSideEncryption,
      'source': ?source,
      'sourceCustomerAlgorithm': ?sourceCustomerAlgorithm,
      'sourceCustomerKey': ?sourceCustomerKey,
      'sourceCustomerKeyMd5': ?sourceCustomerKeyMd5,
      'sourceVersionId': ?sourceVersionId,
      'storageClass': ?storageClass,
      'taggingDirective': ?taggingDirective,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'versionId': ?versionId,
      'websiteRedirect': ?websiteRedirect,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acl: pulumi.decodeOptionalInput(map['acl'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      bucketKeyEnabled: pulumi.decodeOptionalInput(
        map['bucketKeyEnabled'],
        pulumi.decodeBool,
      ),
      cacheControl: pulumi.decodeOptionalInput(
        map['cacheControl'],
        pulumi.decodeString,
      ),
      checksumAlgorithm: pulumi.decodeOptionalInput(
        map['checksumAlgorithm'],
        pulumi.decodeString,
      ),
      checksumCrc32: pulumi.decodeOptionalInput(
        map['checksumCrc32'],
        pulumi.decodeString,
      ),
      checksumCrc32c: pulumi.decodeOptionalInput(
        map['checksumCrc32c'],
        pulumi.decodeString,
      ),
      checksumCrc64nvme: pulumi.decodeOptionalInput(
        map['checksumCrc64nvme'],
        pulumi.decodeString,
      ),
      checksumSha1: pulumi.decodeOptionalInput(
        map['checksumSha1'],
        pulumi.decodeString,
      ),
      checksumSha256: pulumi.decodeOptionalInput(
        map['checksumSha256'],
        pulumi.decodeString,
      ),
      contentDisposition: pulumi.decodeOptionalInput(
        map['contentDisposition'],
        pulumi.decodeString,
      ),
      contentEncoding: pulumi.decodeOptionalInput(
        map['contentEncoding'],
        pulumi.decodeString,
      ),
      contentLanguage: pulumi.decodeOptionalInput(
        map['contentLanguage'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      copyIfMatch: pulumi.decodeOptionalInput(
        map['copyIfMatch'],
        pulumi.decodeString,
      ),
      copyIfModifiedSince: pulumi.decodeOptionalInput(
        map['copyIfModifiedSince'],
        pulumi.decodeString,
      ),
      copyIfNoneMatch: pulumi.decodeOptionalInput(
        map['copyIfNoneMatch'],
        pulumi.decodeString,
      ),
      copyIfUnmodifiedSince: pulumi.decodeOptionalInput(
        map['copyIfUnmodifiedSince'],
        pulumi.decodeString,
      ),
      customerAlgorithm: pulumi.decodeOptionalInput(
        map['customerAlgorithm'],
        pulumi.decodeString,
      ),
      customerKey: pulumi.decodeOptionalInput(
        map['customerKey'],
        pulumi.decodeString,
      ),
      customerKeyMd5: pulumi.decodeOptionalInput(
        map['customerKeyMd5'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      expectedSourceBucketOwner: pulumi.decodeOptionalInput(
        map['expectedSourceBucketOwner'],
        pulumi.decodeString,
      ),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      expires: pulumi.decodeOptionalInput(map['expires'], pulumi.decodeString),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      grants: pulumi.decodeOptionalInput(
        map['grants'],
        (value) => pulumi.decodeObjectList(value, ObjectCopyGrant.fromMap),
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      kmsEncryptionContext: pulumi.decodeOptionalInput(
        map['kmsEncryptionContext'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadataDirective: pulumi.decodeOptionalInput(
        map['metadataDirective'],
        pulumi.decodeString,
      ),
      objectLockEventHold: pulumi.decodeOptionalInput(
        map['objectLockEventHold'],
        pulumi.decodeString,
      ),
      objectLockEventHoldDurationDays: pulumi.decodeOptionalInput(
        map['objectLockEventHoldDurationDays'],
        pulumi.decodeInt,
      ),
      objectLockEventHoldDurationYears: pulumi.decodeOptionalInput(
        map['objectLockEventHoldDurationYears'],
        pulumi.decodeInt,
      ),
      objectLockLegalHoldStatus: pulumi.decodeOptionalInput(
        map['objectLockLegalHoldStatus'],
        pulumi.decodeString,
      ),
      objectLockMode: pulumi.decodeOptionalInput(
        map['objectLockMode'],
        pulumi.decodeString,
      ),
      objectLockRetainUntilDate: pulumi.decodeOptionalInput(
        map['objectLockRetainUntilDate'],
        pulumi.decodeString,
      ),
      overrideProvider: pulumi.decodeOptionalObjectInput(
        map['overrideProvider'],
        ObjectCopyOverrideProvider.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestCharged: pulumi.decodeOptionalInput(
        map['requestCharged'],
        pulumi.decodeBool,
      ),
      requestPayer: pulumi.decodeOptionalInput(
        map['requestPayer'],
        pulumi.decodeString,
      ),
      serverSideEncryption: pulumi.decodeOptionalInput(
        map['serverSideEncryption'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceCustomerAlgorithm: pulumi.decodeOptionalInput(
        map['sourceCustomerAlgorithm'],
        pulumi.decodeString,
      ),
      sourceCustomerKey: pulumi.decodeOptionalInput(
        map['sourceCustomerKey'],
        pulumi.decodeString,
      ),
      sourceCustomerKeyMd5: pulumi.decodeOptionalInput(
        map['sourceCustomerKeyMd5'],
        pulumi.decodeString,
      ),
      sourceVersionId: pulumi.decodeOptionalInput(
        map['sourceVersionId'],
        pulumi.decodeString,
      ),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      taggingDirective: pulumi.decodeOptionalInput(
        map['taggingDirective'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
      websiteRedirect: pulumi.decodeOptionalInput(
        map['websiteRedirect'],
        pulumi.decodeString,
      ),
    );
  }
}
