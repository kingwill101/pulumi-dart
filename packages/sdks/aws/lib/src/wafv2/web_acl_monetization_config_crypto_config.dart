// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_monetization_config_crypto_config_payment_network.dart';

class const WebAclMonetizationConfigCryptoConfig({
  /// Blockchain payment networks configured to receive payments. You can specify 1 to 2 networks. See `paymentNetwork` below for details.
  required final pulumi.Input<
    List<WebAclMonetizationConfigCryptoConfigPaymentNetwork>
  >
  paymentNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'paymentNetworks':
          pulumi.Input.mapInputValue<
            List<WebAclMonetizationConfigCryptoConfigPaymentNetwork>,
            List<Map<String, dynamic>>
          >(
            paymentNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclMonetizationConfigCryptoConfigPaymentNetwork,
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
          WebAclMonetizationConfigCryptoConfigPaymentNetwork.fromMap,
        ),
      ),
    );
  }
}
