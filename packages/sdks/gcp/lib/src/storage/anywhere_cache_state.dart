// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AnywhereCache resources.
class const AnywhereCacheState({
  /// (Optional, Deprecated)
  /// The cache admission policy dictates whether a block should be inserted upon a cache miss.
  /// Note: "admit-on-second-miss" is deprecated and will fallback to "admit-on-first-miss".
  /// Default value is `admit-on-first-miss`.
  /// Possible values are: `admit-on-first-miss`, `admit-on-second-miss`.
  ///
  /// &gt; **Warning:** `admit-on-second-miss` is deprecated and will be removed in a future major release. The backend will ignore this attribute and treat it as `admit-on-first-miss`.
  final pulumi.Input<String?>? admissionPolicy,

  /// The ID of the Anywhere cache instance.
  final pulumi.Input<String?>? anywhereCacheId,

  /// A reference to Bucket resource
  final pulumi.Input<String?>? bucket,

  /// The creation time of the cache instance in RFC 3339 format.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether or not the cache ingests data as the data is written to the bucket.
  final pulumi.Input<bool?>? ingestOnWrite,

  /// True if the cache instance has an active Update long-running operation.
  final pulumi.Input<bool?>? pendingUpdate,

  /// The current state of the cache instance.
  final pulumi.Input<String?>? state,

  /// The TTL of all cache entries in whole seconds. e.g., "7200s". It defaults to `86400s`
  final pulumi.Input<String?>? ttl,

  /// The modification time of the cache instance metadata in RFC 3339 format.
  final pulumi.Input<String?>? updateTime,

  /// The zone in which the cache instance needs to be created. For example, `us-central1-a.`
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admissionPolicy': ?admissionPolicy,
      'anywhereCacheId': ?anywhereCacheId,
      'bucket': ?bucket,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'ingestOnWrite': ?ingestOnWrite,
      'pendingUpdate': ?pendingUpdate,
      'state': ?state,
      'ttl': ?ttl,
      'updateTime': ?updateTime,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admissionPolicy: pulumi.decodeOptionalInput(
        map['admissionPolicy'],
        pulumi.decodeString,
      ),
      anywhereCacheId: pulumi.decodeOptionalInput(
        map['anywhereCacheId'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      ingestOnWrite: pulumi.decodeOptionalInput(
        map['ingestOnWrite'],
        pulumi.decodeBool,
      ),
      pendingUpdate: pulumi.decodeOptionalInput(
        map['pendingUpdate'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
