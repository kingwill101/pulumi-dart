// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_object_context.dart';
import 'get_bucket_object_customer_encryption.dart';
import 'get_bucket_object_retention.dart';

/// Result data returned by getBucketObject.
class const GetBucketObjectResult({
  final String? bucket,

  /// (Computed) [Cache-Control](https://tools.ietf.org/html/rfc7234#section-5.2)
  /// directive to specify caching behavior of object data. If omitted and object is accessible to all anonymous users, the default will be public, max-age=3600
  final String? cacheControl,
  final String? content,

  /// (Computed) [Content-Disposition](https://tools.ietf.org/html/rfc6266) of the object data.
  final String? contentDisposition,

  /// (Computed) [Content-Encoding](https://tools.ietf.org/html/rfc7231#section-3.1.2.2) of the object data.
  final String? contentEncoding,

  /// (Computed) [Content-Language](https://tools.ietf.org/html/rfc7231#section-3.1.3.2) of the object data.
  final String? contentLanguage,

  /// (Computed) [Content-Type](https://tools.ietf.org/html/rfc7231#section-3.1.1.5) of the object data. Defaults to "application/octet-stream" or "text/plain; charset=utf-8".
  final String? contentType,
  final List<GetBucketObjectContext>? contexts,

  /// (Computed) Base 64 CRC32 hash of the uploaded data.
  final String? crc32c,
  final List<GetBucketObjectCustomerEncryption>? customerEncryptions,
  final String? deletionPolicy,

  /// (Computed) Detect changes to local file or changes made outside of Terraform to the file stored on the server. MD5 hash of the data, encoded using [base64](https://datatracker.ietf.org/doc/html/rfc4648#section-4). This field is not present for [composite objects](https://cloud.google.com/storage/docs/composite-objects). For more information about using the MD5 hash, see [Hashes and ETags: Best Practices](https://cloud.google.com/storage/docs/hashes-etags#json-api).
  final String? detectMd5hash,

  /// (Computed) Whether an object is under [event-based hold](https://cloud.google.com/storage/docs/object-holds#hold-types). Event-based hold is a way to retain objects until an event occurs, which is signified by the hold's release (i.e. this value is set to false). After being released (set to false), such objects will be subject to bucket-level retention (if any).
  final bool? eventBasedHold,
  final bool? forceEmptyContentType,

  /// (Computed) The content generation of this object. Used for object [versioning](https://cloud.google.com/storage/docs/object-versioning) and [soft delete](https://cloud.google.com/storage/docs/soft-delete).
  final int? generation,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? kmsKeyName,

  /// (Computed) Base 64 MD5 hash of the uploaded data.
  final String? md5hash,
  final String? md5hexhash,

  /// (Computed) A url reference to download this object.
  final String? mediaLink,
  final Map<String, String>? metadata,
  final String? name,
  final String? outputName,
  final List<GetBucketObjectRetention>? retentions,

  /// (Computed) A url reference to this object.
  final String? selfLink,
  final String? source,
  final String? sourceMd5hash,

  /// (Computed) The [StorageClass](https://cloud.google.com/storage/docs/storage-classes) of the new bucket object.
  /// Supported values include: `MULTI_REGIONAL`, `REGIONAL`, `NEARLINE`, `COLDLINE`, `ARCHIVE`. If not provided, this defaults to the bucket's default
  /// storage class or to a [standard](https://cloud.google.com/storage/docs/storage-classes#standard) class.
  final String? storageClass,

  /// (Computed) Whether an object is under [temporary hold](https://cloud.google.com/storage/docs/object-holds#hold-types). While this flag is set to true, the object is protected against deletion and overwrites.
  final bool? temporaryHold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'cacheControl': ?cacheControl,
      'content': ?content,
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLanguage': ?contentLanguage,
      'contentType': ?contentType,
      'contexts': ?switch (contexts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketObjectContext, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'crc32c': ?crc32c,
      'customerEncryptions': ?switch (customerEncryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketObjectCustomerEncryption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'detectMd5hash': ?detectMd5hash,
      'eventBasedHold': ?eventBasedHold,
      'forceEmptyContentType': ?forceEmptyContentType,
      'generation': ?generation,
      'id': ?id,
      'kmsKeyName': ?kmsKeyName,
      'md5hash': ?md5hash,
      'md5hexhash': ?md5hexhash,
      'mediaLink': ?mediaLink,
      'metadata': ?metadata,
      'name': ?name,
      'outputName': ?outputName,
      'retentions': ?switch (retentions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketObjectRetention,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'source': ?source,
      'sourceMd5hash': ?sourceMd5hash,
      'storageClass': ?storageClass,
      'temporaryHold': ?temporaryHold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      cacheControl: pulumi.decodeOptional(
        map['cacheControl'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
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
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      contexts: pulumi.decodeOptional(
        map['contexts'],
        (value) =>
            pulumi.decodeObjectList(value, GetBucketObjectContext.fromMap),
      ),
      crc32c: pulumi.decodeOptional(map['crc32c'], pulumi.decodeString),
      customerEncryptions: pulumi.decodeOptional(
        map['customerEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketObjectCustomerEncryption.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      detectMd5hash: pulumi.decodeOptional(
        map['detectMd5hash'],
        pulumi.decodeString,
      ),
      eventBasedHold: pulumi.decodeOptional(
        map['eventBasedHold'],
        pulumi.decodeBool,
      ),
      forceEmptyContentType: pulumi.decodeOptional(
        map['forceEmptyContentType'],
        pulumi.decodeBool,
      ),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      md5hash: pulumi.decodeOptional(map['md5hash'], pulumi.decodeString),
      md5hexhash: pulumi.decodeOptional(map['md5hexhash'], pulumi.decodeString),
      mediaLink: pulumi.decodeOptional(map['mediaLink'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputName: pulumi.decodeOptional(map['outputName'], pulumi.decodeString),
      retentions: pulumi.decodeOptional(
        map['retentions'],
        (value) =>
            pulumi.decodeObjectList(value, GetBucketObjectRetention.fromMap),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      sourceMd5hash: pulumi.decodeOptional(
        map['sourceMd5hash'],
        pulumi.decodeString,
      ),
      storageClass: pulumi.decodeOptional(
        map['storageClass'],
        pulumi.decodeString,
      ),
      temporaryHold: pulumi.decodeOptional(
        map['temporaryHold'],
        pulumi.decodeBool,
      ),
    );
  }
}
