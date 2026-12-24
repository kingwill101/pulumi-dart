// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OutboundWebIdentityFederation resources.
class const OutboundWebIdentityFederationState({
  /// A unique issuer URL for your AWS account that hosts the OpenID Connect (OIDC) discovery endpoints.
  final pulumi.Input<String?>? issuerIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'issuerIdentifier': ?issuerIdentifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerIdentifier: pulumi.decodeOptionalInput(
        map['issuerIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
