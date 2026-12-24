// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClientCertificateCommonName({
  /// The common or subject name of the certificate.
  required final pulumi.Input<String> commonName,

  /// Does the Client Certificate have Admin Access to the cluster? Non-admin clients can only perform read only operations on the cluster.
  required final pulumi.Input<bool> isAdmin,

  /// The Issuer Thumbprint of the Certificate.
  ///
  /// &gt; **Note:** Certificate Issuer Thumbprint may become required in the future, `https://docs.microsoft.com/azure/service-fabric/service-fabric-create-cluster-using-cert-cn#download-and-update-a-sample-template`.
  final pulumi.Input<String?>? issuerThumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonName': commonName,
      'isAdmin': isAdmin,
      'issuerThumbprint': ?issuerThumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonName: pulumi.decodeInput(map['commonName'], pulumi.decodeString),
      isAdmin: pulumi.decodeInput(map['isAdmin'], pulumi.decodeBool),
      issuerThumbprint: pulumi.decodeOptionalInput(
        map['issuerThumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
