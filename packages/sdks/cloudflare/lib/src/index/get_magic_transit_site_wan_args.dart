// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_transit_site_wan_get_magic_transit_site_wan_args_doc}
/// Arguments for getMagicTransitSiteWan.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_transit_site_wan_get_magic_transit_site_wan_args_doc}
class const GetMagicTransitSiteWanArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// Identifier
  required final pulumi.Input<String> siteId,

  /// Identifier
  required final pulumi.Input<String> wanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'siteId': siteId,
      'wanId': wanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      wanId: pulumi.decodeInput(map['wanId'], pulumi.decodeString),
    );
  }
}
