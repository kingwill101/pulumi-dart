// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sharing environment is a behavior model for sharing data within a data exchange. This option is configurable for a data exchange.
class const SharingEnvironmentConfigResponse({
  /// Data Clean Room (DCR), used for privacy-safe and secured data sharing.
  required final pulumi.Input<Map<String, dynamic>> dcrExchangeConfig,

  /// Default Analytics Hub data exchange, used for secured data sharing.
  required final pulumi.Input<Map<String, dynamic>> defaultExchangeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dcrExchangeConfig': dcrExchangeConfig,
      'defaultExchangeConfig': defaultExchangeConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dcrExchangeConfig: pulumi.decodeInput(
        map['dcrExchangeConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      defaultExchangeConfig: pulumi.decodeInput(
        map['defaultExchangeConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
