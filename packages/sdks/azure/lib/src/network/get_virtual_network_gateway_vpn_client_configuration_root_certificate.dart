// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNetworkGatewayVpnClientConfigurationRootCertificate({
  /// Specifies the name of the Virtual Network Gateway.
  required final pulumi.Input<String> name,

  /// The public certificate of the root certificate
  /// authority. The certificate must be provided in Base-64 encoded X.509 format
  /// (PEM).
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
