// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBucketObject.
class const GetBucketObjectResult({
  /// ARN of the object.
  final String? arn,

  /// Object data (see **limitations above** to understand cases in which this field is actually available)
  final String? body,
  final String? bucket,

  /// Whether or not to use [Amazon S3 Bucket Keys](https://docs.aws.amazon.com/AmazonS3/latest/dev/bucket-key.html) for SSE-KMS.
  final bool? bucketKeyEnabled,

  /// Caching behavior along the request/reply chain.
  final String? cacheControl,

  /// Presentational information for the object.
  final String? contentDisposition,

  /// What content encodings have been applied to the object and thus what decoding mechanisms must be applied to obtain the media-type referenced by the Content-Type header field.
  final String? contentEncoding,

  /// Language the content is in.
  final String? contentLanguage,

  /// Size of the body in bytes.
  final int? contentLength,

  /// Standard MIME type describing the format of the object data.
  final String? contentType,

  /// [ETag](https://en.wikipedia.org/wiki/HTTP_ETag) generated for the object (an MD5 sum of the object content in case it's not encrypted)
  final String? etag,

  /// If the object expiration is configured (see [object lifecycle management](http://docs.aws.amazon.com/AmazonS3/latest/dev/object-lifecycle-mgmt.html)), the field includes this header. It includes the expiry-date and rule-id key value pairs providing object expiration information. The value of the rule-id is URL encoded.
  final String? expiration,

  /// Date and time at which the object is no longer cacheable.
  final String? expires,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? key,

  /// Last modified date of the object in RFC1123 format (e.g., `Mon, 02 Jan 2006 15:04:05 MST`)
  final String? lastModified,

  /// Map of metadata stored with the object in S3. Keys are always returned in lowercase.
  final Map<String, String>? metadata,

  /// Whether this object has an active [legal hold](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-legal-holds). This field is only returned if you have permission to view an object's legal hold status.
  final String? objectLockLegalHoldStatus,

  /// Object lock [retention mode](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html#object-lock-retention-modes) currently in place for this object.
  final String? objectLockMode,

  /// Date and time when this object's object lock will expire.
  final String? objectLockRetainUntilDate,
  final String? range,
  final String? region,

  /// If the object is stored using server-side encryption (KMS or Amazon S3-managed encryption key), this field includes the chosen encryption and algorithm used.
  final String? serverSideEncryption,

  /// If present, specifies the ID of the KMS master encryption key that was used for the object.
  final String? sseKmsKeyId,

  /// [Storage class](http://docs.aws.amazon.com/AmazonS3/latest/dev/storage-class-intro.html) information of the object. Available for all objects except for `Standard` storage class objects.
  final String? storageClass,

  /// Map of tags assigned to the object.
  final Map<String, String>? tags,
  final String? versionId,

  /// If the bucket is configured as a website, redirects requests for this object to another object in the same bucket or to an external URL. Amazon S3 stores the value of this header in the object metadata.
  final String? websiteRedirectLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'body': ?body,
      'bucket': ?bucket,
      'bucketKeyEnabled': ?bucketKeyEnabled,
      'cacheControl': ?cacheControl,
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLanguage': ?contentLanguage,
      'contentLength': ?contentLength,
      'contentType': ?contentType,
      'etag': ?etag,
      'expiration': ?expiration,
      'expires': ?expires,
      'id': ?id,
      'key': ?key,
      'lastModified': ?lastModified,
      'metadata': ?metadata,
      'objectLockLegalHoldStatus': ?objectLockLegalHoldStatus,
      'objectLockMode': ?objectLockMode,
      'objectLockRetainUntilDate': ?objectLockRetainUntilDate,
      'range': ?range,
      'region': ?region,
      'serverSideEncryption': ?serverSideEncryption,
      'sseKmsKeyId': ?sseKmsKeyId,
      'storageClass': ?storageClass,
      'tags': ?tags,
      'versionId': ?versionId,
      'websiteRedirectLocation': ?websiteRedirectLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      body: pulumi.decodeOptional(map['body'], pulumi.decodeString),
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      bucketKeyEnabled: pulumi.decodeOptional(
        map['bucketKeyEnabled'],
        pulumi.decodeBool,
      ),
      cacheControl: pulumi.decodeOptional(
        map['cacheControl'],
        pulumi.decodeString,
      ),
      contentDisposition: pulumi.decodeOptional(
        map['contentDisposition'],
        pulumi.decodeString,
      ),
      contentEncoding: pulumi.decodeOptional(
        map['contentEncoding'],
        pulumi.decodeString,
      ),
      contentLanguage: pulumi.decodeOptional(
        map['contentLanguage'],
        pulumi.decodeString,
      ),
      contentLength: pulumi.decodeOptional(
        map['contentLength'],
        pulumi.decodeInt,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expiration: pulumi.decodeOptional(map['expiration'], pulumi.decodeString),
      expires: pulumi.decodeOptional(map['expires'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      objectLockLegalHoldStatus: pulumi.decodeOptional(
        map['objectLockLegalHoldStatus'],
        pulumi.decodeString,
      ),
      objectLockMode: pulumi.decodeOptional(
        map['objectLockMode'],
        pulumi.decodeString,
      ),
      objectLockRetainUntilDate: pulumi.decodeOptional(
        map['objectLockRetainUntilDate'],
        pulumi.decodeString,
      ),
      range: pulumi.decodeOptional(map['range'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serverSideEncryption: pulumi.decodeOptional(
        map['serverSideEncryption'],
        pulumi.decodeString,
      ),
      sseKmsKeyId: pulumi.decodeOptional(
        map['sseKmsKeyId'],
        pulumi.decodeString,
      ),
      storageClass: pulumi.decodeOptional(
        map['storageClass'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionId: pulumi.decodeOptional(map['versionId'], pulumi.decodeString),
      websiteRedirectLocation: pulumi.decodeOptional(
        map['websiteRedirectLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
