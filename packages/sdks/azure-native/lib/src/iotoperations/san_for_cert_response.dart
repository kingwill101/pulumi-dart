// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subject Alternative Names (SANs) for certificate.
class const SanForCertResponse({
  /// DNS SANs.
  required final pulumi.Input<List<String>> dns,

  /// IP address SANs.
  required final pulumi.Input<List<String>> ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dns': dns, 'ip': ip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dns: pulumi.decodeInput(
        map['dns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ip: pulumi.decodeInput(
        map['ip'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
