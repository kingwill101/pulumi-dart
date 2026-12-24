// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationPortalOptionsSignInOptions({
  /// URL that accepts authentication requests for an application.
  final pulumi.Input<String?>? applicationUrl,

  /// Determines how IAM Identity Center navigates the user to the target application.
  /// Valid values are `APPLICATION` and `IDENTITY_CENTER`.
  /// If `APPLICATION` is set, IAM Identity Center redirects the customer to the configured `applicationUrl`.
  /// If `IDENTITY_CENTER` is set, IAM Identity Center uses SAML identity-provider initiated authentication to sign the customer directly into a SAML-based application.
  required final pulumi.Input<String> origin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationUrl': ?applicationUrl,
      'origin': origin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationUrl: pulumi.decodeOptionalInput(
        map['applicationUrl'],
        pulumi.decodeString,
      ),
      origin: pulumi.decodeInput(map['origin'], pulumi.decodeString),
    );
  }
}
