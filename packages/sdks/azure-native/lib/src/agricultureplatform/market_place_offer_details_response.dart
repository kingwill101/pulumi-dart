// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Marketplace offer details of Agri solution.
class const MarketPlaceOfferDetailsResponse({
  /// Publisher Id.
  required final pulumi.Input<String> publisherId,

  /// Saas offer Id.
  required final pulumi.Input<String> saasOfferId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publisherId': publisherId,
      'saasOfferId': saasOfferId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publisherId: pulumi.decodeInput(map['publisherId'], pulumi.decodeString),
      saasOfferId: pulumi.decodeInput(map['saasOfferId'], pulumi.decodeString),
    );
  }
}
