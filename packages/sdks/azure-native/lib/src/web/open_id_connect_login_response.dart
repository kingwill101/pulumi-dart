// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the login flow of the custom Open ID Connect provider.
class const OpenIdConnectLoginResponse({
  /// The name of the claim that contains the users name.
  final pulumi.Input<String?>? nameClaimType,

  /// A list of the scopes that should be requested while authenticating.
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nameClaimType': ?nameClaimType,
      'scopes': ?scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nameClaimType: pulumi.decodeOptionalInput(
        map['nameClaimType'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
