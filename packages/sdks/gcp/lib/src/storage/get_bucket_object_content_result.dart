// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_object_content_context.dart';
import 'get_bucket_object_content_customer_encryption.dart';
import 'get_bucket_object_content_retention.dart';

/// Result data returned by getBucketObjectContent.
class const GetBucketObjectContentResult({
  final String? bucket,
  final String? cacheControl,

  /// (Computed) The content of the object.
  final String? content,

  /// (Computed) Base64 encoded version of the object content.
  /// Use this when dealing with binary data.
  final String? contentBase64,

  /// (Computed) Base64 encoded SHA512 checksum of file content.
  final String? contentBase64sha512,
  final String? contentDisposition,
  final String? contentEncoding,

  /// (Computed) Hex encoded SHA512 checksum of file content.
  final String? contentHexsha512,
  final String? contentLanguage,
  final String? contentType,
  final List<GetBucketObjectContentContext>? contexts,
  final String? crc32c,
  final List<GetBucketObjectContentCustomerEncryption>? customerEncryptions,
  final String? deletionPolicy,
  final String? detectMd5hash,
  final bool? eventBasedHold,
  final bool? forceEmptyContentType,
  final int? generation,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? kmsKeyName,
  final String? md5hash,
  final String? md5hexhash,
  final String? mediaLink,
  final Map<String, String>? metadata,
  final String? name,
  final String? outputName,
  final List<GetBucketObjectContentRetention>? retentions,
  final String? selfLink,
  final String? source,
  final String? sourceMd5hash,
  final String? storageClass,
  final bool? temporaryHold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'cacheControl': ?cacheControl,
      'content': ?content,
      'contentBase64': ?contentBase64,
      'contentBase64sha512': ?contentBase64sha512,
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentHexsha512': ?contentHexsha512,
      'contentLanguage': ?contentLanguage,
      'contentType': ?contentType,
      'contexts': ?switch (contexts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketObjectContentContext,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'crc32c': ?crc32c,
      'customerEncryptions': ?switch (customerEncryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketObjectContentCustomerEncryption,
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
            GetBucketObjectContentRetention,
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
      contentBase64: pulumi.decodeOptional(
        map['contentBase64'],
        pulumi.decodeString,
      ),
      contentBase64sha512: pulumi.decodeOptional(
        map['contentBase64sha512'],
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
      contentHexsha512: pulumi.decodeOptional(
        map['contentHexsha512'],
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
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketObjectContentContext.fromMap,
        ),
      ),
      crc32c: pulumi.decodeOptional(map['crc32c'], pulumi.decodeString),
      customerEncryptions: pulumi.decodeOptional(
        map['customerEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketObjectContentCustomerEncryption.fromMap,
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
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketObjectContentRetention.fromMap,
        ),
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
