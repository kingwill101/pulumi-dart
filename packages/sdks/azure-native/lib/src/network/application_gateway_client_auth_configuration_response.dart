// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application gateway client authentication configuration.
class const ApplicationGatewayClientAuthConfigurationResponse({
  /// Verify client certificate issuer name on the application gateway.
  final pulumi.Input<bool?>? verifyClientCertIssuerDN,

  /// Verify client certificate revocation status.
  final pulumi.Input<String?>? verifyClientRevocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'verifyClientCertIssuerDN': ?verifyClientCertIssuerDN,
      'verifyClientRevocation': ?verifyClientRevocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      verifyClientCertIssuerDN: pulumi.decodeOptionalInput(
        map['verifyClientCertIssuerDN'],
        pulumi.decodeBool,
      ),
      verifyClientRevocation: pulumi.decodeOptionalInput(
        map['verifyClientRevocation'],
        pulumi.decodeString,
      ),
    );
  }
}
