// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_monetization_config_crypto_config_payment_network.dart';

class const RuleGroupMonetizationConfigCryptoConfig({
  /// Blockchain payment networks configured to receive payments. You can specify 1 to 2 networks. See `paymentNetwork` below for details.
  required final pulumi.Input<
    List<RuleGroupMonetizationConfigCryptoConfigPaymentNetwork>
  >
  paymentNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'paymentNetworks':
          pulumi.Input.mapInputValue<
            List<RuleGroupMonetizationConfigCryptoConfigPaymentNetwork>,
            List<Map<String, dynamic>>
          >(
            paymentNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupMonetizationConfigCryptoConfigPaymentNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paymentNetworks: pulumi.decodeInput(
        map['paymentNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupMonetizationConfigCryptoConfigPaymentNetwork.fromMap,
        ),
      ),
    );
  }
}
