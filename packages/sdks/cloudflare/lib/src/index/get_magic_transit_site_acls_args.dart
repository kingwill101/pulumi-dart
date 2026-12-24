// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_transit_site_acls_get_magic_transit_site_acls_args_doc}
/// Arguments for getMagicTransitSiteAcls.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_transit_site_acls_get_magic_transit_site_acls_args_doc}
class const GetMagicTransitSiteAclsArgs({
  /// Identifier
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Identifier
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'siteId': siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
