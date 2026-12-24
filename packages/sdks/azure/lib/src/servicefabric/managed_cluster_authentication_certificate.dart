// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedClusterAuthenticationCertificate({
  /// The certificate's CN.
  final pulumi.Input<String?>? commonName,

  /// The thumbprint of the certificate.
  required final pulumi.Input<String> thumbprint,

  /// The type of the certificate. Can be `AdminClient` or `ReadOnlyClient`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonName': ?commonName,
      'thumbprint': thumbprint,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
