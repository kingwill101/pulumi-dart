// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the AzureAD Auth flow.
class const IdentityServiceAzureADConfigGkehubV1alpha({
  /// ID for the registered client application that makes authentication requests to the Azure AD identity provider.
  final pulumi.Input<String?>? clientId,

  /// Input only. Unencrypted AzureAD client secret will be passed to the GKE Hub CLH.
  final pulumi.Input<String?>? clientSecret,

  /// The redirect URL that kubectl uses for authorization.
  final pulumi.Input<String?>? kubectlRedirectUri,

  /// Kind of Azure AD account to be authenticated. Supported values are or for accounts belonging to a specific tenant.
  final pulumi.Input<String?>? tenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'kubectlRedirectUri': ?kubectlRedirectUri,
      'tenant': ?tenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      kubectlRedirectUri: pulumi.decodeOptionalInput(
        map['kubectlRedirectUri'],
        pulumi.decodeString,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], pulumi.decodeString),
    );
  }
}
