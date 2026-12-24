// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for web single sign-on for the OIDC provider.
class const GoogleIamAdminV1WorkforcePoolProviderOidcWebSsoConfigResponse({
  /// Additional scopes to request for in the OIDC authentication request on top of scopes requested by default. By default, the `openid`, `profile` and `email` scopes that are supported by the identity provider are requested. Each additional scope may be at most 256 characters. A maximum of 10 additional scopes may be configured.
  required final pulumi.Input<List<String>> additionalScopes,

  /// The behavior for how OIDC Claims are included in the `assertion` object used for attribute mapping and attribute condition.
  required final pulumi.Input<String> assertionClaimsBehavior,

  /// The Response Type to request for in the OIDC Authorization Request for web sign-in. The `CODE` Response Type is recommended to avoid the Implicit Flow, for security reasons.
  required final pulumi.Input<String> responseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalScopes': additionalScopes,
      'assertionClaimsBehavior': assertionClaimsBehavior,
      'responseType': responseType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalScopes: pulumi.decodeInput(
        map['additionalScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      assertionClaimsBehavior: pulumi.decodeInput(
        map['assertionClaimsBehavior'],
        pulumi.decodeString,
      ),
      responseType: pulumi.decodeInput(
        map['responseType'],
        pulumi.decodeString,
      ),
    );
  }
}
