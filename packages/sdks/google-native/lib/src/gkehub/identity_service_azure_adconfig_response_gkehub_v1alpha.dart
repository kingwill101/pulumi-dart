// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the AzureAD Auth flow.
class const IdentityServiceAzureADConfigResponseGkehubV1alpha({
  /// ID for the registered client application that makes authentication requests to the Azure AD identity provider.
  required final pulumi.Input<String> clientId,

  /// Input only. Unencrypted AzureAD client secret will be passed to the GKE Hub CLH.
  required final pulumi.Input<String> clientSecret,

  /// Encrypted AzureAD client secret.
  required final pulumi.Input<String> encryptedClientSecret,

  /// The redirect URL that kubectl uses for authorization.
  required final pulumi.Input<String> kubectlRedirectUri,

  /// Kind of Azure AD account to be authenticated. Supported values are or for accounts belonging to a specific tenant.
  required final pulumi.Input<String> tenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': clientSecret,
      'encryptedClientSecret': encryptedClientSecret,
      'kubectlRedirectUri': kubectlRedirectUri,
      'tenant': tenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      encryptedClientSecret: pulumi.decodeInput(
        map['encryptedClientSecret'],
        pulumi.decodeString,
      ),
      kubectlRedirectUri: pulumi.decodeInput(
        map['kubectlRedirectUri'],
        pulumi.decodeString,
      ),
      tenant: pulumi.decodeInput(map['tenant'], pulumi.decodeString),
    );
  }
}
