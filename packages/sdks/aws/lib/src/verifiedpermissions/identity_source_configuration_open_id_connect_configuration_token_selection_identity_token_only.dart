// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdentitySourceConfigurationOpenIdConnectConfigurationTokenSelectionIdentityTokenOnly({
  /// ID token audience, or client ID, claim values that you want to accept in your policy store from an OIDC identity provider.
  final pulumi.Input<List<String>?>? clientIds,

  /// Claim that determines the principal in OIDC identity tokens.
  final pulumi.Input<String?>? principalIdClaim,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIds': ?clientIds,
      'principalIdClaim': ?principalIdClaim,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIds: pulumi.decodeOptionalInput(
        map['clientIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principalIdClaim: pulumi.decodeOptionalInput(
        map['principalIdClaim'],
        pulumi.decodeString,
      ),
    );
  }
}
