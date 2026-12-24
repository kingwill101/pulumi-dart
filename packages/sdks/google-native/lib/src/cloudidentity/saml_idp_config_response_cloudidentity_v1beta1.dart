// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SAML IDP (identity provider) configuration.
class const SamlIdpConfigResponseCloudidentityV1beta1({
  /// The **Change Password URL** of the identity provider. Users will be sent to this URL when changing their passwords at `myaccount.google.com`. This takes precedence over the change password URL configured at customer-level. Must use `HTTPS`.
  required final pulumi.Input<String> changePasswordUri,

  /// The SAML **Entity ID** of the identity provider.
  required final pulumi.Input<String> entityId,

  /// The **Logout Redirect URL** (sign-out page URL) of the identity provider. When a user clicks the sign-out link on a Google page, they will be redirected to this URL. This is a pure redirect with no attached SAML `LogoutRequest` i.e. SAML single logout is not supported. Must use `HTTPS`.
  required final pulumi.Input<String> logoutRedirectUri,

  /// The `SingleSignOnService` endpoint location (sign-in page URL) of the identity provider. This is the URL where the `AuthnRequest` will be sent. Must use `HTTPS`. Assumed to accept the `HTTP-Redirect` binding.
  required final pulumi.Input<String> singleSignOnServiceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changePasswordUri': changePasswordUri,
      'entityId': entityId,
      'logoutRedirectUri': logoutRedirectUri,
      'singleSignOnServiceUri': singleSignOnServiceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changePasswordUri: pulumi.decodeInput(
        map['changePasswordUri'],
        pulumi.decodeString,
      ),
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      logoutRedirectUri: pulumi.decodeInput(
        map['logoutRedirectUri'],
        pulumi.decodeString,
      ),
      singleSignOnServiceUri: pulumi.decodeInput(
        map['singleSignOnServiceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
