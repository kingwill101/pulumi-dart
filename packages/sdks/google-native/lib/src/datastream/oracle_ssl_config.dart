// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Oracle SSL configuration information.
class const OracleSslConfig({
  /// Input only. PEM-encoded certificate of the CA that signed the source database server's certificate.
  final pulumi.Input<String?>? caCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'caCertificate': ?caCertificate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificate: pulumi.decodeOptionalInput(
        map['caCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
