// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TenantOauthIdpConfigResponseType({
  /// If true, authorization code is returned from IdP's authorization endpoint.
  final pulumi.Input<bool?>? code,

  /// If true, ID token is returned from IdP's authorization endpoint.
  final pulumi.Input<bool?>? idToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code, 'idToken': ?idToken};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeBool),
      idToken: pulumi.decodeOptionalInput(map['idToken'], pulumi.decodeBool),
    );
  }
}
