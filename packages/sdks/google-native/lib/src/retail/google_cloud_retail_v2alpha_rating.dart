// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The rating of a Product.
class const GoogleCloudRetailV2alphaRating({
  /// The average rating of the Product. The rating is scaled at 1-5. Otherwise, an INVALID_ARGUMENT error is returned.
  final pulumi.Input<double?>? averageRating,

  /// The total number of ratings. This value is independent of the value of rating_histogram. This value must be nonnegative. Otherwise, an INVALID_ARGUMENT error is returned.
  final pulumi.Input<int?>? ratingCount,

  /// List of rating counts per rating value (index = rating - 1). The list is empty if there is no rating. If the list is non-empty, its size is always 5. Otherwise, an INVALID_ARGUMENT error is returned. For example, [41, 14, 13, 47, 303]. It means that the Product got 41 ratings with 1 star, 14 ratings with 2 star, and so on.
  final pulumi.Input<List<int>?>? ratingHistogram,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'averageRating': ?averageRating,
      'ratingCount': ?ratingCount,
      'ratingHistogram': ?ratingHistogram,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      averageRating: pulumi.decodeOptionalInput(
        map['averageRating'],
        pulumi.decodeNumber,
      ),
      ratingCount: pulumi.decodeOptionalInput(
        map['ratingCount'],
        pulumi.decodeInt,
      ),
      ratingHistogram: pulumi.decodeOptionalInput(
        map['ratingHistogram'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
