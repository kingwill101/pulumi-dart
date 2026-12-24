// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkloadIdentityPoolInlineTrustConfigAdditionalTrustBundleTrustAnchor({
  /// PEM certificate of the PKI used for validation. Must only contain one ca
  /// certificate(either root or intermediate cert).
  required final pulumi.Input<String> pemCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pemCertificate': pemCertificate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pemCertificate: pulumi.decodeInput(
        map['pemCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
