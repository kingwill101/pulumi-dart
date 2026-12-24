// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_monetization_config_crypto_config.dart';

class const WebAclMonetizationConfig({
  /// Cryptocurrency payment configuration for the web ACL. See `cryptoConfig` below for details.
  final pulumi.Input<WebAclMonetizationConfigCryptoConfig?>? cryptoConfig,

  /// Currency mode for monetized requests. Valid values are `TEST` and `REAL`. Defaults to `REAL`.
  final pulumi.Input<String?>? currencyMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclMonetizationConfigCryptoConfig,
            Map<String, dynamic>
          >(cryptoConfig, (value) => value.toMap()),
      'currencyMode': ?currencyMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoConfig: pulumi.decodeOptionalObjectInput(
        map['cryptoConfig'],
        WebAclMonetizationConfigCryptoConfig.fromMap,
      ),
      currencyMode: pulumi.decodeOptionalInput(
        map['currencyMode'],
        pulumi.decodeString,
      ),
    );
  }
}
