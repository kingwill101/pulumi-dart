// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolWebAuthnConfiguration({
  /// The authentication domain that passkeys providers use as a relying party.
  final pulumi.Input<String?>? relyingPartyId,

  /// If your user pool should require a passkey. Must be one of `required` or `preferred`.
  final pulumi.Input<String?>? userVerification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'relyingPartyId': ?relyingPartyId,
      'userVerification': ?userVerification,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      relyingPartyId: pulumi.decodeOptionalInput(
        map['relyingPartyId'],
        pulumi.decodeString,
      ),
      userVerification: pulumi.decodeOptionalInput(
        map['userVerification'],
        pulumi.decodeString,
      ),
    );
  }
}
