// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_transit_site_acl_get_magic_transit_site_acl_args_doc}
/// Arguments for getMagicTransitSiteAcl.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_transit_site_acl_get_magic_transit_site_acl_args_doc}
class const GetMagicTransitSiteAclArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// Identifier
  required final pulumi.Input<String> aclId,

  /// Identifier
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'aclId': aclId,
      'siteId': siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      aclId: pulumi.decodeInput(map['aclId'], pulumi.decodeString),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
