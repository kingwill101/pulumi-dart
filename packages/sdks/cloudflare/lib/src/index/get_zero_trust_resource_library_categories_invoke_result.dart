// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_resource_library_categories_result.dart';

/// Result data returned by getZeroTrustResourceLibraryCategories.
class const GetZeroTrustResourceLibraryCategoriesInvokeResult({
  final String? accountId,

  /// Number of results to return. Defaults to 25; values are clamped to 1–250.
  final int? limit,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Number of results to skip. Defaults to 0; negative values are clamped to 0. Ignored when `cursor` is provided.
  final int? offset,

  /// The items returned by the data source
  final List<GetZeroTrustResourceLibraryCategoriesResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'limit': ?limit,
      'maxItems': ?maxItems,
      'offset': ?offset,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustResourceLibraryCategoriesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      limit: pulumi.decodeOptional(map['limit'], pulumi.decodeInt),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      offset: pulumi.decodeOptional(map['offset'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustResourceLibraryCategoriesResult.fromMap,
        ),
      ),
    );
  }
}
