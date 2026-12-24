// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_r2_managed_domain_r2_managed_domain_args_doc}
/// The set of arguments for R2ManagedDomain.
/// {@endtemplate}
/// {@macro pulumi_index_r2_managed_domain_r2_managed_domain_args_doc}
class const R2ManagedDomainArgs({
  /// Cloudflare account ID that owns the R2 resource.
  required final pulumi.Input<String> accountId,

  /// Name of the bucket.
  required final pulumi.Input<String> bucketName,

  /// Whether to enable public bucket access at the r2.dev domain.
  required final pulumi.Input<bool> enabled,

  /// Jurisdiction of the bucket
  final pulumi.Input<String?>? jurisdiction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bucketName': bucketName,
      'enabled': enabled,
      'jurisdiction': ?jurisdiction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
    );
  }
}
