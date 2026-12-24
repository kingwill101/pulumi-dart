// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for client certificates on the cluster.
class const ClientCertificateConfigResponseContainerV1beta1({
  /// Issue a client certificate.
  required final pulumi.Input<bool> issueClientCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'issueClientCertificate': issueClientCertificate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issueClientCertificate: pulumi.decodeInput(
        map['issueClientCertificate'],
        pulumi.decodeBool,
      ),
    );
  }
}
