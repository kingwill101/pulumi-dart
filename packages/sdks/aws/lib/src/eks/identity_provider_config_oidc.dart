// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdentityProviderConfigOidc({
  /// Client ID for the OpenID Connect identity provider.
  required final pulumi.Input<String> clientId,

  /// The JWT claim that the provider will use to return groups.
  final pulumi.Input<String?>? groupsClaim,

  /// A prefix that is prepended to group claims e.g., `oidc:`.
  final pulumi.Input<String?>? groupsPrefix,

  /// The name of the identity provider config.
  required final pulumi.Input<String> identityProviderConfigName,

  /// Issuer URL for the OpenID Connect identity provider.
  required final pulumi.Input<String> issuerUrl,

  /// The key value pairs that describe required claims in the identity token.
  final pulumi.Input<Map<String, String>?>? requiredClaims,

  /// The JWT claim that the provider will use as the username.
  final pulumi.Input<String?>? usernameClaim,

  /// A prefix that is prepended to username claims.
  final pulumi.Input<String?>? usernamePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'groupsClaim': ?groupsClaim,
      'groupsPrefix': ?groupsPrefix,
      'identityProviderConfigName': identityProviderConfigName,
      'issuerUrl': issuerUrl,
      'requiredClaims': ?requiredClaims,
      'usernameClaim': ?usernameClaim,
      'usernamePrefix': ?usernamePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      groupsClaim: pulumi.decodeOptionalInput(
        map['groupsClaim'],
        pulumi.decodeString,
      ),
      groupsPrefix: pulumi.decodeOptionalInput(
        map['groupsPrefix'],
        pulumi.decodeString,
      ),
      identityProviderConfigName: pulumi.decodeInput(
        map['identityProviderConfigName'],
        pulumi.decodeString,
      ),
      issuerUrl: pulumi.decodeInput(map['issuerUrl'], pulumi.decodeString),
      requiredClaims: pulumi.decodeOptionalInput(
        map['requiredClaims'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      usernameClaim: pulumi.decodeOptionalInput(
        map['usernameClaim'],
        pulumi.decodeString,
      ),
      usernamePrefix: pulumi.decodeOptionalInput(
        map['usernamePrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
