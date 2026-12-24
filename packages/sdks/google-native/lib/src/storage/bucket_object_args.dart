// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_object_customer_encryption.dart';
import 'bucket_object_owner.dart';
import 'bucket_object_retention.dart';
import 'object_access_control.dart';

/// {@template pulumi_storage_v1_bucket_object_args_doc}
/// The set of arguments for BucketObject.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_bucket_object_args_doc}
class const BucketObjectArgs({
  /// Access controls on the object.
  final pulumi.Input<List<ObjectAccessControl>?>? acl,

  /// The name of the bucket containing this object.
  required final pulumi.Input<String> bucket,

  /// Cache-Control directive for the object data. If omitted, and the object is accessible to all anonymous users, the default will be public, max-age=3600.
  final pulumi.Input<String?>? cacheControl,

  /// Number of underlying components that make up this object. Components are accumulated by compose operations.
  final pulumi.Input<int?>? componentCount,

  /// Content-Disposition of the object data.
  final pulumi.Input<String?>? contentDisposition,

  /// Content-Encoding of the object data.
  final pulumi.Input<String?>? contentEncoding,

  /// Content-Language of the object data.
  final pulumi.Input<String?>? contentLanguage,

  /// Content-Type of the object data. If an object is stored without a Content-Type, it is served as application/octet-stream.
  final pulumi.Input<String?>? contentType,

  /// CRC32c checksum, as described in RFC 4960, Appendix B; encoded using base64 in big-endian byte order. For more information about using the CRC32c checksum, see Hashes and ETags: Best Practices.
  final pulumi.Input<String?>? crc32c,

  /// A timestamp in RFC 3339 format specified by the user for an object.
  final pulumi.Input<String?>? customTime,

  /// Metadata of customer-supplied encryption key, if the object is encrypted by such a key.
  final pulumi.Input<BucketObjectCustomerEncryption?>? customerEncryption,

  /// HTTP 1.1 Entity tag for the object.
  final pulumi.Input<String?>? etag,

  /// Whether an object is under event-based hold. Event-based hold is a way to retain objects until an event occurs, which is signified by the hold's release (i.e. this value is set to false). After being released (set to false), such objects will be subject to bucket-level retention (if any). One sample use case of this flag is for banks to hold loan documents for at least 3 years after loan is paid in full. Here, bucket-level retention is 3 years and the event is the loan being paid in full. In this example, these objects will be held intact for any number of years until the event has occurred (event-based hold on the object is released) and then 3 more years after that. That means retention duration of the objects begins from the moment event-based hold transitioned from true to false.
  final pulumi.Input<bool?>? eventBasedHold,

  /// The content generation of this object. Used for object versioning.
  final pulumi.Input<String?>? generation,

  /// This is the time (in the future) when the soft-deleted object will no longer be restorable. It is equal to the soft delete time plus the current soft delete retention duration of the bucket.
  final pulumi.Input<String?>? hardDeleteTime,

  /// The ID of the object, including the bucket name, object name, and generation number.
  final pulumi.Input<String?>? id,

  /// Makes the operation conditional on whether the object's current generation matches the given value. Setting to 0 makes the operation succeed only if there are no live versions of the object.
  final pulumi.Input<String?>? ifGenerationMatch,

  /// Makes the operation conditional on whether the object's current generation does not match the given value. If no live object exists, the precondition fails. Setting to 0 makes the operation succeed only if there is a live version of the object.
  final pulumi.Input<String?>? ifGenerationNotMatch,

  /// Makes the operation conditional on whether the object's current metageneration matches the given value.
  final pulumi.Input<String?>? ifMetagenerationMatch,

  /// Makes the operation conditional on whether the object's current metageneration does not match the given value.
  final pulumi.Input<String?>? ifMetagenerationNotMatch,

  /// The kind of item this is. For objects, this is always storage#object.
  final pulumi.Input<String?>? kind,

  /// Not currently supported. Specifying the parameter causes the request to fail with status code 400 - Bad Request.
  final pulumi.Input<String?>? kmsKeyName,

  /// MD5 hash of the data; encoded using base64. For more information about using the MD5 hash, see Hashes and ETags: Best Practices.
  final pulumi.Input<String?>? md5Hash,

  /// Media download link.
  final pulumi.Input<String?>? mediaLink,

  /// User-provided metadata, in key/value pairs.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The version of the metadata for this object at this generation. Used for preconditions and for detecting changes in metadata. A metageneration number is only meaningful in the context of a particular generation of a particular object.
  final pulumi.Input<String?>? metageneration,

  /// The name of the object. Required if not specified by URL parameter.
  final pulumi.Input<String?>? name,

  /// The owner of the object. This will always be the uploader of the object.
  final pulumi.Input<BucketObjectOwner?>? owner,

  /// Apply a predefined set of access controls to this object.
  final pulumi.Input<String?>? predefinedAcl,

  /// Set of properties to return. Defaults to noAcl, unless the object resource specifies the acl property, when it defaults to full.
  final pulumi.Input<String?>? projection,

  /// A collection of object level retention parameters.
  final pulumi.Input<BucketObjectRetention?>? retention,

  /// A server-determined value that specifies the earliest time that the object's retention period expires. This value is in RFC 3339 format. Note 1: This field is not provided for objects with an active event-based hold, since retention expiration is unknown until the hold is removed. Note 2: This value can be provided even when temporary hold is set (so that the user can reason about policy without having to first unset the temporary hold).
  final pulumi.Input<String?>? retentionExpirationTime,

  /// The link to this object.
  final pulumi.Input<String?>? selfLink,

  /// Content-Length of the data in bytes.
  final pulumi.Input<String?>? size,

  /// The time at which the object became soft-deleted in RFC 3339 format.
  final pulumi.Input<String?>? softDeleteTime,
  final pulumi.Input<dynamic>? source,

  /// Storage class of the object.
  final pulumi.Input<String?>? storageClass,

  /// Whether an object is under temporary hold. While this flag is set to true, the object is protected against deletion and overwrites. A common use case of this flag is regulatory investigations where objects need to be retained while the investigation is ongoing. Note that unlike event-based hold, temporary hold does not impact retention expiration time of an object.
  final pulumi.Input<bool?>? temporaryHold,

  /// The creation time of the object in RFC 3339 format.
  final pulumi.Input<String?>? timeCreated,

  /// The time at which the object became noncurrent in RFC 3339 format. Will be returned if and only if this version of the object has been deleted.
  final pulumi.Input<String?>? timeDeleted,

  /// The time at which the object's storage class was last changed. When the object is initially created, it will be set to timeCreated.
  final pulumi.Input<String?>? timeStorageClassUpdated,

  /// The modification time of the object metadata in RFC 3339 format. Set initially to object creation time and then updated whenever any metadata of the object changes. This includes changes made by a requester, such as modifying custom metadata, as well as changes made by Cloud Storage on behalf of a requester, such as changing the storage class based on an Object Lifecycle Configuration.
  final pulumi.Input<String?>? updated,

  /// The project to be billed for this request. Required for Requester Pays buckets.
  final pulumi.Input<String?>? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acl':
          ?pulumi.Input.mapOptionalInputValue<
            List<ObjectAccessControl>,
            List<Map<String, dynamic>>
          >(
            acl,
            (value) =>
                pulumi.Input.encodeList<
                  ObjectAccessControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bucket': bucket,
      'cacheControl': ?cacheControl,
      'componentCount': ?componentCount,
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLanguage': ?contentLanguage,
      'contentType': ?contentType,
      'crc32c': ?crc32c,
      'customTime': ?customTime,
      'customerEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            BucketObjectCustomerEncryption,
            Map<String, dynamic>
          >(customerEncryption, (value) => value.toMap()),
      'etag': ?etag,
      'eventBasedHold': ?eventBasedHold,
      'generation': ?generation,
      'hardDeleteTime': ?hardDeleteTime,
      'id': ?id,
      'ifGenerationMatch': ?ifGenerationMatch,
      'ifGenerationNotMatch': ?ifGenerationNotMatch,
      'ifMetagenerationMatch': ?ifMetagenerationMatch,
      'ifMetagenerationNotMatch': ?ifMetagenerationNotMatch,
      'kind': ?kind,
      'kmsKeyName': ?kmsKeyName,
      'md5Hash': ?md5Hash,
      'mediaLink': ?mediaLink,
      'metadata': ?metadata,
      'metageneration': ?metageneration,
      'name': ?name,
      'owner':
          ?pulumi.Input.mapOptionalInputValue<
            BucketObjectOwner,
            Map<String, dynamic>
          >(owner, (value) => value.toMap()),
      'predefinedAcl': ?predefinedAcl,
      'projection': ?projection,
      'retention':
          ?pulumi.Input.mapOptionalInputValue<
            BucketObjectRetention,
            Map<String, dynamic>
          >(retention, (value) => value.toMap()),
      'retentionExpirationTime': ?retentionExpirationTime,
      'selfLink': ?selfLink,
      'size': ?size,
      'softDeleteTime': ?softDeleteTime,
      'source': ?source,
      'storageClass': ?storageClass,
      'temporaryHold': ?temporaryHold,
      'timeCreated': ?timeCreated,
      'timeDeleted': ?timeDeleted,
      'timeStorageClassUpdated': ?timeStorageClassUpdated,
      'updated': ?updated,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acl: pulumi.decodeOptionalInput(
        map['acl'],
        (value) => pulumi.decodeObjectList(value, ObjectAccessControl.fromMap),
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      cacheControl: pulumi.decodeOptionalInput(
        map['cacheControl'],
        pulumi.decodeString,
      ),
      componentCount: pulumi.decodeOptionalInput(
        map['componentCount'],
        pulumi.decodeInt,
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
      crc32c: pulumi.decodeOptionalInput(map['crc32c'], pulumi.decodeString),
      customTime: pulumi.decodeOptionalInput(
        map['customTime'],
        pulumi.decodeString,
      ),
      customerEncryption: pulumi.decodeOptionalObjectInput(
        map['customerEncryption'],
        BucketObjectCustomerEncryption.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      eventBasedHold: pulumi.decodeOptionalInput(
        map['eventBasedHold'],
        pulumi.decodeBool,
      ),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      hardDeleteTime: pulumi.decodeOptionalInput(
        map['hardDeleteTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ifGenerationMatch: pulumi.decodeOptionalInput(
        map['ifGenerationMatch'],
        pulumi.decodeString,
      ),
      ifGenerationNotMatch: pulumi.decodeOptionalInput(
        map['ifGenerationNotMatch'],
        pulumi.decodeString,
      ),
      ifMetagenerationMatch: pulumi.decodeOptionalInput(
        map['ifMetagenerationMatch'],
        pulumi.decodeString,
      ),
      ifMetagenerationNotMatch: pulumi.decodeOptionalInput(
        map['ifMetagenerationNotMatch'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      md5Hash: pulumi.decodeOptionalInput(map['md5Hash'], pulumi.decodeString),
      mediaLink: pulumi.decodeOptionalInput(
        map['mediaLink'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metageneration: pulumi.decodeOptionalInput(
        map['metageneration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalObjectInput(
        map['owner'],
        BucketObjectOwner.fromMap,
      ),
      predefinedAcl: pulumi.decodeOptionalInput(
        map['predefinedAcl'],
        pulumi.decodeString,
      ),
      projection: pulumi.decodeOptionalInput(
        map['projection'],
        pulumi.decodeString,
      ),
      retention: pulumi.decodeOptionalObjectInput(
        map['retention'],
        BucketObjectRetention.fromMap,
      ),
      retentionExpirationTime: pulumi.decodeOptionalInput(
        map['retentionExpirationTime'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      softDeleteTime: pulumi.decodeOptionalInput(
        map['softDeleteTime'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      temporaryHold: pulumi.decodeOptionalInput(
        map['temporaryHold'],
        pulumi.decodeBool,
      ),
      timeCreated: pulumi.decodeOptionalInput(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      timeDeleted: pulumi.decodeOptionalInput(
        map['timeDeleted'],
        pulumi.decodeString,
      ),
      timeStorageClassUpdated: pulumi.decodeOptionalInput(
        map['timeStorageClassUpdated'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeString),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
