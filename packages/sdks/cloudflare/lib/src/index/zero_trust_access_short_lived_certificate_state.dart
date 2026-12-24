// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustAccessShortLivedCertificate resources.
class const ZeroTrustAccessShortLivedCertificateState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// UUID.
  final pulumi.Input<String?>? appId,

  /// The Application Audience (AUD) tag. Identifies the application associated with the CA.
  final pulumi.Input<String?>? aud,

  /// The public key to add to your SSH server configuration.
  final pulumi.Input<String?>? publicKey,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appId': ?appId,
      'aud': ?aud,
      'publicKey': ?publicKey,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      aud: pulumi.decodeOptionalInput(map['aud'], pulumi.decodeString),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
