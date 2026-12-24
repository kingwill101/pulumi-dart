// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdentitySourceConfigurationOpenIdConnectConfigurationTokenSelectionAccessTokenOnly({
  /// Access token aud claim values that you want to accept in your policy store.
  final pulumi.Input<List<String>?>? audiences,

  /// Claim that determines the principal in OIDC access tokens.
  final pulumi.Input<String?>? principalIdClaim,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audiences': ?audiences,
      'principalIdClaim': ?principalIdClaim,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audiences: pulumi.decodeOptionalInput(
        map['audiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principalIdClaim: pulumi.decodeOptionalInput(
        map['principalIdClaim'],
        pulumi.decodeString,
      ),
    );
  }
}
