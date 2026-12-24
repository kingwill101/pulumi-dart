// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InboundOidcSsoProfileIdpConfig({
  /// The **Change Password URL** of the identity provider. Users will be sent to this URL
  /// when changing their passwords at `myaccount.google.com`. This takes precedence over
  /// the change password URL configured at customer-level. Must use `HTTPS`.
  final pulumi.Input<String?>? changePasswordUri,

  /// The Issuer identifier for the IdP. Must be a URL. The discovery URL will be derived
  /// from this as described in Section 4 of the OIDC specification.
  required final pulumi.Input<String> issuerUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changePasswordUri': ?changePasswordUri,
      'issuerUri': issuerUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changePasswordUri: pulumi.decodeOptionalInput(
        map['changePasswordUri'],
        pulumi.decodeString,
      ),
      issuerUri: pulumi.decodeInput(map['issuerUri'], pulumi.decodeString),
    );
  }
}
