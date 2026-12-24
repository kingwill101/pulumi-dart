// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// X509 Certificate Authentication properties.
class const X509ManualCertificateResponse({
  /// Kubernetes secret containing an X.509 client certificate. This is a reference to the secret through an identifying name, not the secret itself.
  required final pulumi.Input<String> secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretRef': secretRef};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretRef: pulumi.decodeInput(map['secretRef'], pulumi.decodeString),
    );
  }
}
