// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupMonetizationConfigCryptoConfigPaymentNetworkPrices({
  /// Base price amount per request, expressed as a decimal string with up to 3 decimal places. Minimum `0.001`, maximum `999999999.999` (for example, `"0.001"`).
  required final pulumi.Input<String> amount,

  /// Currency of the price amount. Valid value is `USDC`.
  required final pulumi.Input<String> currency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'amount': amount, 'currency': currency};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeInput(map['amount'], pulumi.decodeString),
      currency: pulumi.decodeInput(map['currency'], pulumi.decodeString),
    );
  }
}
