// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionBackendServiceDynamicForwardingForwardProxy({
  /// (Required, Beta)
  /// A boolean flag enabling dynamic forwarding proxy.
  required final pulumi.Input<bool> enabled,

  /// (Required, Beta)
  /// Determines the dynamic forwarding proxy mode
  /// Possible values are: `DIRECT_FORWARDING`, `CLOUD_RUN`.
  required final pulumi.Input<String> proxyMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'proxyMode': proxyMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      proxyMode: pulumi.decodeInput(map['proxyMode'], pulumi.decodeString),
    );
  }
}
