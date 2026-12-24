// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Items in the MarketSetPrices array.
class const MarketSetPricesItemsResponse({
  /// The currency of the locked price value. Validation: Required. Must be a valid ISO 4217 3-letter currency code.
  required final pulumi.Input<String> currency,
  required final pulumi.Input<List<String>> markets,

  /// The locked price for the priceable node. Validation: Required. Must be greater than or equal to 0. If the case of billing plans. This represents the price for each cycle charge.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currency': currency,
      'markets': markets,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currency: pulumi.decodeInput(map['currency'], pulumi.decodeString),
      markets: pulumi.decodeInput(
        map['markets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
