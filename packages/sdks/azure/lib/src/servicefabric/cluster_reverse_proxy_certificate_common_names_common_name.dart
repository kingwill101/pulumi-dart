// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterReverseProxyCertificateCommonNamesCommonName({
  /// The common or subject name of the certificate.
  required final pulumi.Input<String> certificateCommonName,

  /// The Issuer Thumbprint of the Certificate.
  ///
  /// &gt; **Note:** Certificate Issuer Thumbprint may become required in the future, `https://docs.microsoft.com/azure/service-fabric/service-fabric-create-cluster-using-cert-cn#download-and-update-a-sample-template`.
  final pulumi.Input<String?>? certificateIssuerThumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateCommonName': certificateCommonName,
      'certificateIssuerThumbprint': ?certificateIssuerThumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateCommonName: pulumi.decodeInput(
        map['certificateCommonName'],
        pulumi.decodeString,
      ),
      certificateIssuerThumbprint: pulumi.decodeOptionalInput(
        map['certificateIssuerThumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
