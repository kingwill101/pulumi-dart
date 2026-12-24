// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointAuthenticationOption({
  /// The ID of the Active Directory to be used for authentication if type is `directory-service-authentication`.
  final pulumi.Input<String?>? activeDirectoryId,

  /// The ARN of the client certificate. The certificate must be signed by a certificate authority (CA) and it must be provisioned in AWS Certificate Manager (ACM). Only necessary when type is set to `certificate-authentication`.
  final pulumi.Input<String?>? rootCertificateChainArn,

  /// The ARN of the IAM SAML identity provider if type is `federated-authentication`.
  final pulumi.Input<String?>? samlProviderArn,

  /// The ARN of the IAM SAML identity provider for the self service portal if type is `federated-authentication`.
  final pulumi.Input<String?>? selfServiceSamlProviderArn,

  /// The type of client authentication to be used. Specify `certificate-authentication` to use certificate-based authentication, `directory-service-authentication` to use Active Directory authentication, or `federated-authentication` to use Federated Authentication via SAML 2.0.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryId': ?activeDirectoryId,
      'rootCertificateChainArn': ?rootCertificateChainArn,
      'samlProviderArn': ?samlProviderArn,
      'selfServiceSamlProviderArn': ?selfServiceSamlProviderArn,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryId: pulumi.decodeOptionalInput(
        map['activeDirectoryId'],
        pulumi.decodeString,
      ),
      rootCertificateChainArn: pulumi.decodeOptionalInput(
        map['rootCertificateChainArn'],
        pulumi.decodeString,
      ),
      samlProviderArn: pulumi.decodeOptionalInput(
        map['samlProviderArn'],
        pulumi.decodeString,
      ),
      selfServiceSamlProviderArn: pulumi.decodeOptionalInput(
        map['selfServiceSamlProviderArn'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
