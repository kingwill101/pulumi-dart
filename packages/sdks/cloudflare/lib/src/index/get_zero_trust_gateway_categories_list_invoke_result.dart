// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_categories_list_result.dart';

/// Result data returned by getZeroTrustGatewayCategoriesList.
class const GetZeroTrustGatewayCategoriesListInvokeResult({
  /// Provide the identifier string.
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetZeroTrustGatewayCategoriesListResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustGatewayCategoriesListResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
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
          GetZeroTrustGatewayCategoriesListResult.fromMap,
        ),
      ),
    );
  }
}
