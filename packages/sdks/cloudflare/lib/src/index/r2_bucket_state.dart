// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering R2Bucket resources.
class const R2BucketState({
  /// Cloudflare account ID that owns the R2 resource.
  final pulumi.Input<String?>? accountId,

  /// Creation timestamp.
  final pulumi.Input<String?>? creationDate,

  /// Whether destroying the bucket first deletes every object in it. Without it, destroying a bucket that still has objects fails. The objects are deleted permanently, by an R2 job that empties the bucket. The setting is read from state, so set it to `true` and apply before you destroy the bucket. A bucket with event notification rules can't be emptied. Objects protected by bucket lock rules can't be deleted, and in-progress multipart uploads aren't aborted, so a bucket that has any of these still can't be deleted. This setting exists only in Terraform and isn't sent to the Cloudflare API. Defaults to `false`.
  final pulumi.Input<bool?>? forceDestroy,

  /// Jurisdiction where objects in this bucket are guaranteed to be stored.
  /// Available values: "default", "eu", "fedramp", "us".
  final pulumi.Input<String?>? jurisdiction,

  /// Location of the bucket.
  /// Available values: "apac", "eeur", "enam", "weur", "wnam", "oc".  Note: `location` is only honored the first time a bucket with a given name is created. If you delete and recreate a bucket with the same name, the original bucket location will be used. It is also a best-effort, not a guarantee, of bucket location.
  final pulumi.Input<String?>? location,

  /// Name of the bucket.
  final pulumi.Input<String?>? name,

  /// Storage class for newly uploaded objects, unless specified otherwise.
  /// Available values: "Standard", "InfrequentAccess".
  final pulumi.Input<String?>? storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'creationDate': ?creationDate,
      'forceDestroy': ?forceDestroy,
      'jurisdiction': ?jurisdiction,
      'location': ?location,
      'name': ?name,
      'storageClass': ?storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
