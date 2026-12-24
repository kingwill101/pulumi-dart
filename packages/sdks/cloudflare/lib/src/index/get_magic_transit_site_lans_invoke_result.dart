// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_lans_result.dart';

/// Result data returned by getMagicTransitSiteLans.
class const GetMagicTransitSiteLansInvokeResult({
  /// Identifier
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetMagicTransitSiteLansResult>? results,

  /// Identifier
  final String? siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMagicTransitSiteLansResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'siteId': ?siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMagicTransitSiteLansResult.fromMap,
        ),
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
    );
  }
}
