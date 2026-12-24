// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfilePostgresqlProfileSslConfigServerVerification({
  /// PEM-encoded server root CA certificate.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> caCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'caCertificate': caCertificate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificate: pulumi.decodeInput(
        map['caCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
