// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_filter.dart';

/// {@template pulumi_index_get_magic_transit_site_get_magic_transit_site_args_doc}
/// Arguments for getMagicTransitSite.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_transit_site_get_magic_transit_site_args_doc}
class const GetMagicTransitSiteArgs({
  /// Identifier
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetMagicTransitSiteFilter?>? filter,

  /// Identifier
  final pulumi.Input<String?>? siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetMagicTransitSiteFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'siteId': ?siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetMagicTransitSiteFilter.fromMap,
      ),
      siteId: pulumi.decodeOptionalInput(map['siteId'], pulumi.decodeString),
    );
  }
}
