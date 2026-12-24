// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_transit_cf1_site_get_magic_transit_cf1_site_args_doc}
/// Arguments for getMagicTransitCf1Site.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_transit_cf1_site_get_magic_transit_cf1_site_args_doc}
class const GetMagicTransitCf1SiteArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// Identifier
  required final pulumi.Input<String> cf1SiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'cf1SiteId': cf1SiteId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      cf1SiteId: pulumi.decodeInput(map['cf1SiteId'], pulumi.decodeString),
    );
  }
}
