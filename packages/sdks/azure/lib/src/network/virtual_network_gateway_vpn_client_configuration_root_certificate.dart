// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkGatewayVpnClientConfigurationRootCertificate({
  /// A user-defined name of the root certificate.
  required final pulumi.Input<String> name,

  /// The public certificate of the root certificate authority. The certificate must be provided in Base-64 encoded X.509 format (PEM). In particular, this argument *must not* include the `-----BEGIN CERTIFICATE-----` or `-----END CERTIFICATE-----` markers, nor any newlines.
  required final pulumi.Input<String> publicCertData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'publicCertData': publicCertData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicCertData: pulumi.decodeInput(
        map['publicCertData'],
        pulumi.decodeString,
      ),
    );
  }
}
