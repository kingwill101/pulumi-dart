// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIntegrationRuntimeConnectionInfo.
class const GetIntegrationRuntimeConnectionInfoResult({
  /// The on-premises integration runtime host URL.
  final String? hostServiceUri,

  /// The integration runtime SSL certificate thumbprint. Click-Once application uses it to do server validation.
  final String? identityCertThumbprint,

  /// Whether the identity certificate is expired.
  final bool? isIdentityCertExprired,

  /// The public key for encrypting a credential when transferring the credential to the integration runtime.
  final String? publicKey,

  /// The token generated in service. Callers use this token to authenticate to integration runtime.
  final String? serviceToken,

  /// The integration runtime version.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostServiceUri': ?hostServiceUri,
      'identityCertThumbprint': ?identityCertThumbprint,
      'isIdentityCertExprired': ?isIdentityCertExprired,
      'publicKey': ?publicKey,
      'serviceToken': ?serviceToken,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostServiceUri: pulumi.decodeOptional(
        map['hostServiceUri'],
        pulumi.decodeString,
      ),
      identityCertThumbprint: pulumi.decodeOptional(
        map['identityCertThumbprint'],
        pulumi.decodeString,
      ),
      isIdentityCertExprired: pulumi.decodeOptional(
        map['isIdentityCertExprired'],
        pulumi.decodeBool,
      ),
      publicKey: pulumi.decodeOptional(map['publicKey'], pulumi.decodeString),
      serviceToken: pulumi.decodeOptional(
        map['serviceToken'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
