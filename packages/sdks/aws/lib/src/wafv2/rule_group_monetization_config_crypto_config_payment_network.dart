// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_monetization_config_crypto_config_payment_network_prices.dart';

class const RuleGroupMonetizationConfigCryptoConfigPaymentNetwork({
  /// Blockchain network used for settlement. Valid values are `BASE`, `SOLANA`, `BASE_SEPOLIA`, and `SOLANA_DEVNET`.
  required final pulumi.Input<String> chain,

  /// Price configuration for this payment network. Currently supports a single price entry. See `prices` below for details.
  required final pulumi.Input<
    RuleGroupMonetizationConfigCryptoConfigPaymentNetworkPrices
  >
  prices,

  /// Payee wallet address on the specified blockchain that receives payments.
  required final pulumi.Input<String> walletAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chain': chain,
      'prices':
          pulumi.Input.mapInputValue<
            RuleGroupMonetizationConfigCryptoConfigPaymentNetworkPrices,
            Map<String, dynamic>
          >(prices, (value) => value.toMap()),
      'walletAddress': walletAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chain: pulumi.decodeInput(map['chain'], pulumi.decodeString),
      prices: pulumi.decodeObjectInput(
        map['prices'],
        RuleGroupMonetizationConfigCryptoConfigPaymentNetworkPrices.fromMap,
      ),
      walletAddress: pulumi.decodeInput(
        map['walletAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
