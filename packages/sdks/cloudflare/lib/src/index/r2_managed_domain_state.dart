// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering R2ManagedDomain resources.
class const R2ManagedDomainState({
  /// Cloudflare account ID that owns the R2 resource.
  final pulumi.Input<String?>? accountId,

  /// Bucket ID.
  final pulumi.Input<String?>? bucketId,

  /// Name of the bucket.
  final pulumi.Input<String?>? bucketName,

  /// Domain name of the bucket's r2.dev domain.
  final pulumi.Input<String?>? domain,

  /// Whether to enable public bucket access at the r2.dev domain.
  final pulumi.Input<bool?>? enabled,

  /// Jurisdiction of the bucket
  final pulumi.Input<String?>? jurisdiction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketId': ?bucketId,
      'bucketName': ?bucketName,
      'domain': ?domain,
      'enabled': ?enabled,
      'jurisdiction': ?jurisdiction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucketId: pulumi.decodeOptionalInput(
        map['bucketId'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
    );
  }
}
