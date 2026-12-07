// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_r2_bucket_r2_bucket_args_doc}
/// The set of arguments for R2Bucket.
/// {@endtemplate}
/// {@macro pulumi_index_r2_bucket_r2_bucket_args_doc}
class R2BucketArgs {
  /// Cloudflare account ID that owns the R2 resource.
  final pulumi.Input<String> accountId;
  /// Whether destroying the bucket first deletes every object in it. Without it, destroying a bucket that still has objects fails. The objects are deleted permanently, by an R2 job that empties the bucket. The setting is read from state, so set it to `true` and apply before you destroy the bucket. A bucket with event notification rules can't be emptied. Objects protected by bucket lock rules can't be deleted, and in-progress multipart uploads aren't aborted, so a bucket that has any of these still can't be deleted. This setting exists only in Terraform and isn't sent to the Cloudflare API. Defaults to `false`.
  final pulumi.Input<bool?>? forceDestroy;
  /// Jurisdiction where objects in this bucket are guaranteed to be stored.
  /// Available values: "default", "eu", "fedramp", "us".
  final pulumi.Input<String?>? jurisdiction;
  /// Location of the bucket.
  /// Available values: "apac", "eeur", "enam", "weur", "wnam", "oc".  Note: `location` is only honored the first time a bucket with a given name is created. If you delete and recreate a bucket with the same name, the original bucket location will be used. It is also a best-effort, not a guarantee, of bucket location.
  final pulumi.Input<String?>? location;
  /// Name of the bucket.
  final pulumi.Input<String> name;
  /// Storage class for newly uploaded objects, unless specified otherwise.
  /// Available values: "Standard", "InfrequentAccess".
  final pulumi.Input<String?>? storageClass;

  /// Creates a new [R2BucketArgs].
  /// [accountId] Cloudflare account ID that owns the R2 resource.
  /// [forceDestroy] Whether destroying the bucket first deletes every object in it. Without it, destroying a bucket that still has objects fails. The objects are deleted permanently, by an R2 job that empties the bucket. The setting is read from state, so set it to `true` and apply before you destroy the bucket. A bucket with event notification rules can't be emptied. Objects protected by bucket lock rules can't be deleted, and in-progress multipart uploads aren't aborted, so a bucket that has any of these still can't be deleted. This setting exists only in Terraform and isn't sent to the Cloudflare API. Defaults to `false`.
  /// [jurisdiction] Jurisdiction where objects in this bucket are guaranteed to be stored.
  /// [location] Location of the bucket.
  /// [name] Name of the bucket.
  /// [storageClass] Storage class for newly uploaded objects, unless specified otherwise.
  const R2BucketArgs({
    required this.accountId,
    this.forceDestroy,
    this.jurisdiction,
    this.location,
    required this.name,
    this.storageClass,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'forceDestroy': ?forceDestroy,
      'jurisdiction': ?jurisdiction,
      'location': ?location,
      'name': name,
      'storageClass': ?storageClass,
    };
  }

  factory R2BucketArgs.fromMap(Map<String, dynamic> map) {
    return R2BucketArgs(
      accountId: pulumi.Input.fromValue(map['accountId'] as String),
      forceDestroy: (() { final guardedValue = map['forceDestroy']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      jurisdiction: (() { final guardedValue = map['jurisdiction']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      location: (() { final guardedValue = map['location']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: pulumi.Input.fromValue(map['name'] as String),
      storageClass: (() { final guardedValue = map['storageClass']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
