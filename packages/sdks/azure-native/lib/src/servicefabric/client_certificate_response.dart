// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Client certificate definition.
class const ClientCertificateResponse({
  /// Certificate common name.
  final pulumi.Input<String?>? commonName,

  /// Indicates if the client certificate has admin access to the cluster. Non admin clients can perform only read only operations on the cluster.
  required final pulumi.Input<bool> isAdmin,

  /// Issuer thumbprint for the certificate. Only used together with CommonName.
  final pulumi.Input<String?>? issuerThumbprint,

  /// Certificate thumbprint.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonName': ?commonName,
      'isAdmin': isAdmin,
      'issuerThumbprint': ?issuerThumbprint,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      isAdmin: pulumi.decodeInput(map['isAdmin'], pulumi.decodeBool),
      issuerThumbprint: pulumi.decodeOptionalInput(
        map['issuerThumbprint'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
