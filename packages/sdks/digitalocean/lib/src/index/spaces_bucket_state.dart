// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spaces_bucket_cors_rule.dart';
import 'spaces_bucket_lifecycle_rule.dart';
import 'spaces_bucket_versioning.dart';

/// Input properties used for looking up and filtering SpacesBucket resources.
class const SpacesBucketState({
  /// Canned ACL applied on bucket creation: `private` or `public-read` (Defaults to `private`)
  final pulumi.Input<String?>? acl,

  /// The FQDN of the bucket (e.g. bucket-name.nyc3.digitaloceanspaces.com)
  final pulumi.Input<String?>? bucketDomainName,

  /// The uniform resource name for the bucket
  final pulumi.Input<String?>? bucketUrn,

  /// A rule of Cross-Origin Resource Sharing (documented below).
  final pulumi.Input<List<SpacesBucketCorsRule>?>? corsRules,

  /// The FQDN of the bucket without the bucket name (e.g. nyc3.digitaloceanspaces.com)
  final pulumi.Input<String?>? endpoint,

  /// Unless `true`, the bucket will only be destroyed if empty (Defaults to `false`)
  final pulumi.Input<bool?>? forceDestroy,

  /// A configuration of object lifecycle management (documented below).
  final pulumi.Input<List<SpacesBucketLifecycleRule>?>? lifecycleRules,

  /// The name of the bucket
  final pulumi.Input<String?>? name,

  /// The region where the bucket resides (Defaults to `nyc3`)
  final pulumi.Input<dynamic>? region,

  /// A state of versioning (documented below)
  final pulumi.Input<SpacesBucketVersioning?>? versioning,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acl': ?acl,
      'bucketDomainName': ?bucketDomainName,
      'bucketUrn': ?bucketUrn,
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpacesBucketCorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<
                  SpacesBucketCorsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endpoint': ?endpoint,
      'forceDestroy': ?forceDestroy,
      'lifecycleRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpacesBucketLifecycleRule>,
            List<Map<String, dynamic>>
          >(
            lifecycleRules,
            (value) =>
                pulumi.Input.encodeList<
                  SpacesBucketLifecycleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'versioning':
          ?pulumi.Input.mapOptionalInputValue<
            SpacesBucketVersioning,
            Map<String, dynamic>
          >(versioning, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acl: pulumi.decodeOptionalInput(map['acl'], pulumi.decodeString),
      bucketDomainName: pulumi.decodeOptionalInput(
        map['bucketDomainName'],
        pulumi.decodeString,
      ),
      bucketUrn: pulumi.decodeOptionalInput(
        map['bucketUrn'],
        pulumi.decodeString,
      ),
      corsRules: pulumi.decodeOptionalInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(value, SpacesBucketCorsRule.fromMap),
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      lifecycleRules: pulumi.decodeOptionalInput(
        map['lifecycleRules'],
        (value) =>
            pulumi.decodeObjectList(value, SpacesBucketLifecycleRule.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], (value) => value),
      versioning: pulumi.decodeOptionalObjectInput(
        map['versioning'],
        SpacesBucketVersioning.fromMap,
      ),
    );
  }
}
