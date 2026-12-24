// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiEventConfigAuthProviderOpenidConnectConfig({
  /// TTL in seconds for the authentication token.
  final pulumi.Input<int?>? authTtl,

  /// Client ID for the OpenID Connect provider.
  final pulumi.Input<String?>? clientId,

  /// TTL in seconds for the issued at time.
  final pulumi.Input<int?>? iatTtl,

  /// Issuer URL for the OpenID Connect provider.
  required final pulumi.Input<String> issuer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authTtl': ?authTtl,
      'clientId': ?clientId,
      'iatTtl': ?iatTtl,
      'issuer': issuer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authTtl: pulumi.decodeOptionalInput(map['authTtl'], pulumi.decodeInt),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      iatTtl: pulumi.decodeOptionalInput(map['iatTtl'], pulumi.decodeInt),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
    );
  }
}
