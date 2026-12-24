// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_monetization_config_crypto_config.dart';

class const RuleGroupMonetizationConfig({
  /// Cryptocurrency payment configuration for the rule group. See `cryptoConfig` below for details.
  final pulumi.Input<RuleGroupMonetizationConfigCryptoConfig?>? cryptoConfig,

  /// Currency mode for monetized requests. Valid values are `TEST` and `REAL`. Defaults to `REAL`.
  final pulumi.Input<String?>? currencyMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupMonetizationConfigCryptoConfig,
            Map<String, dynamic>
          >(cryptoConfig, (value) => value.toMap()),
      'currencyMode': ?currencyMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoConfig'],
        RuleGroupMonetizationConfigCryptoConfig.fromMap,
      ),
      currencyMode: pulumi.decodeOptionalInput(
        map['currencyMode'],
        pulumi.decodeString,
      ),
    );
  }
}
