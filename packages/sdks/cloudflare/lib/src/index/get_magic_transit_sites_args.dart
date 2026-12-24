// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_transit_sites_get_magic_transit_sites_args_doc}
/// Arguments for getMagicTransitSites.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_transit_sites_get_magic_transit_sites_args_doc}
class const GetMagicTransitSitesArgs({
  /// Identifier
  final pulumi.Input<String?>? accountId,

  /// Identifier
  final pulumi.Input<String?>? connectorid,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'connectorid': ?connectorid,
      'maxItems': ?maxItems,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      connectorid: pulumi.decodeOptionalInput(
        map['connectorid'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
    );
  }
}
