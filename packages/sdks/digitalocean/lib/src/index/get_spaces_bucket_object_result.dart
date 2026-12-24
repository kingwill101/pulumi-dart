// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSpacesBucketObject.
class const GetSpacesBucketObjectResult({
  /// Object data (see **limitations above** to understand cases in which this field is actually available)
  final String? body,
  final String? bucket,

  /// Specifies caching behavior along the request/reply chain.
  final String? cacheControl,

  /// Specifies presentational information for the object.
  final String? contentDisposition,

  /// Specifies what content encodings have been applied to the object and thus what decoding mechanisms must be applied to obtain the media-type referenced by the Content-Type header field.
  final String? contentEncoding,

  /// The language the content is in.
  final String? contentLanguage,

  /// Size of the body in bytes.
  final int? contentLength,

  /// A standard MIME type describing the format of the object data.
  final String? contentType,

  /// [ETag](https://en.wikipedia.org/wiki/HTTP_ETag) generated for the object (an MD5 sum of the object content in case it's not encrypted)
  final String? etag,

  /// If the object expiration is configured (see [object lifecycle management](http://docs.aws.amazon.com/AmazonS3/latest/dev/object-lifecycle-mgmt.html)), the field includes this header. It includes the expiry-date and rule-id key value pairs providing object expiration information. The value of the rule-id is URL encoded.
  final String? expiration,

  /// The date and time at which the object is no longer cacheable.
  final String? expires,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? key,

  /// Last modified date of the object in RFC1123 format (e.g. `Mon, 02 Jan 2006 15:04:05 MST`)
  final String? lastModified,

  /// A map of metadata stored with the object in Spaces
  final Map<String, String>? metadata,
  final String? range,
  final String? region,

  /// The latest version ID of the object returned.
  final String? versionId,

  /// If the bucket is configured as a website, redirects requests for this object to another object in the same bucket or to an external URL. Spaces stores the value of this header in the object metadata.
  final String? websiteRedirectLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'bucket': ?bucket,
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
      'range': ?range,
      'region': ?region,
      'versionId': ?versionId,
      'websiteRedirectLocation': ?websiteRedirectLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptional(map['body'], pulumi.decodeString),
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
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
      range: pulumi.decodeOptional(map['range'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      versionId: pulumi.decodeOptional(map['versionId'], pulumi.decodeString),
      websiteRedirectLocation: pulumi.decodeOptional(
        map['websiteRedirectLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
