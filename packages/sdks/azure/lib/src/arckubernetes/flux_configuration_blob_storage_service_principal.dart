// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FluxConfigurationBlobStorageServicePrincipal({
  /// Base64-encoded certificate used to authenticate a Service Principal .
  final pulumi.Input<String?>? clientCertificateBase64,

  /// Specifies the password for the certificate used to authenticate a Service Principal .
  final pulumi.Input<String?>? clientCertificatePassword,

  /// Specifies whether to include x5c header in client claims when acquiring a token to enable subject name / issuer based authentication for the client certificate.
  final pulumi.Input<bool?>? clientCertificateSendChain,

  /// Specifies the client ID for authenticating a Service Principal.
  required final pulumi.Input<String> clientId,

  /// Specifies the client secret for authenticating a Service Principal.
  final pulumi.Input<String?>? clientSecret,

  /// Specifies the tenant ID for authenticating a Service Principal.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificateBase64': ?clientCertificateBase64,
      'clientCertificatePassword': ?clientCertificatePassword,
      'clientCertificateSendChain': ?clientCertificateSendChain,
      'clientId': clientId,
      'clientSecret': ?clientSecret,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificateBase64: pulumi.decodeOptionalInput(
        map['clientCertificateBase64'],
        pulumi.decodeString,
      ),
      clientCertificatePassword: pulumi.decodeOptionalInput(
        map['clientCertificatePassword'],
        pulumi.decodeString,
      ),
      clientCertificateSendChain: pulumi.decodeOptionalInput(
        map['clientCertificateSendChain'],
        pulumi.decodeBool,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
