// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Promotion specification.
class const GoogleCloudRetailV2alphaPromotion({
  /// Promotion identifier, which is the final component of name. For example, this field is "free_gift", if name is `projects/*/locations/global/catalogs/default_catalog/promotions/free_gift`. The value must be a UTF-8 encoded string with a length limit of 128 characters, and match the pattern: `a-zA-Z*`. For example, id0LikeThis or ID_1_LIKE_THIS. Otherwise, an INVALID_ARGUMENT error is returned. Corresponds to Google Merchant Center property [promotion_id](https://support.google.com/merchants/answer/7050148).
  final pulumi.Input<String?>? promotionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'promotionId': ?promotionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      promotionId: pulumi.decodeOptionalInput(
        map['promotionId'],
        pulumi.decodeString,
      ),
    );
  }
}
