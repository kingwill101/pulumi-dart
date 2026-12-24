// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFrontdoorCustomDomainTlCipherSuiteCustomCipher({
  /// A set of TLS 1.2 cipher suites.
  required final pulumi.Input<List<String>> tls12s,

  /// A set of TLS 1.3 cipher suites.
  required final pulumi.Input<List<String>> tls13s,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tls12s': tls12s, 'tls13s': tls13s};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tls12s: pulumi.decodeInput(
        map['tls12s'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tls13s: pulumi.decodeInput(
        map['tls13s'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
