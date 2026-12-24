// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'predefined_url_category_response.dart';

/// Result data returned by listGlobalRulestackPredefinedUrlCategories.
class const ListGlobalRulestackPredefinedUrlCategoriesResult({
  /// next link
  final String? nextLink,

  /// predefined url categories
  final List<PredefinedUrlCategoryResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PredefinedUrlCategoryResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          PredefinedUrlCategoryResponse.fromMap,
        ),
      ),
    );
  }
}
