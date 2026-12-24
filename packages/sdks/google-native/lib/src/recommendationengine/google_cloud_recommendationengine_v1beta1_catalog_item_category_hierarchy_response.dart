// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Category represents catalog item category hierarchy.
class const GoogleCloudRecommendationengineV1beta1CatalogItemCategoryHierarchyResponse({
  /// Catalog item categories. Each category should be a UTF-8 encoded string with a length limit of 2 KiB. Note that the order in the list denotes the specificity (from least to most specific).
  required final pulumi.Input<List<String>> categories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'categories': categories};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
