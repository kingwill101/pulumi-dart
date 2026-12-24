// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL configuration.
class const SslConfigResponseAlloydbV1alpha({
  /// Optional. Certificate Authority (CA) source. Only CA_SOURCE_MANAGED is supported currently, and is the default value.
  required final pulumi.Input<String> caSource,

  /// Optional. SSL mode. Specifies client-server SSL/TLS connection behavior.
  required final pulumi.Input<String> sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'caSource': caSource, 'sslMode': sslMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caSource: pulumi.decodeInput(map['caSource'], pulumi.decodeString),
      sslMode: pulumi.decodeInput(map['sslMode'], pulumi.decodeString),
    );
  }
}
