// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterMasterAuthClientCertificateConfig({
  /// Whether client certificate authorization is enabled for this cluster.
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
