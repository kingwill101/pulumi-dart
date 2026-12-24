// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthProviderAuthProviderTypeParamsXaaAuthProviderCustomIssuer({
  /// Optional. The issuer identifier of the target Authorization Server.
  final pulumi.Input<String?>? issuer,

  /// Required. The token endpoint of the target OAuth authorization server to retrieve resource tokens.
  required final pulumi.Input<String> tokenUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'issuer': ?issuer, 'tokenUrl': tokenUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      tokenUrl: pulumi.decodeInput(map['tokenUrl'], pulumi.decodeString),
    );
  }
}
