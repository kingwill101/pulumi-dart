// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_transit_site_lan_get_magic_transit_site_lan_args_doc}
/// Arguments for getMagicTransitSiteLan.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_transit_site_lan_get_magic_transit_site_lan_args_doc}
class const GetMagicTransitSiteLanArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// Identifier
  required final pulumi.Input<String> lanId,

  /// Identifier
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'lanId': lanId,
      'siteId': siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      lanId: pulumi.decodeInput(map['lanId'], pulumi.decodeString),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
