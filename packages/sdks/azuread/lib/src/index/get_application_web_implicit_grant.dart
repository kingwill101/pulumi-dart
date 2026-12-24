// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationWebImplicitGrant({
  /// Whether this web application can request an access token using OAuth 2.0 implicit flow.
  required final pulumi.Input<bool> accessTokenIssuanceEnabled,

  /// Whether this web application can request an ID token using OAuth 2.0 implicit flow.
  required final pulumi.Input<bool> idTokenIssuanceEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenIssuanceEnabled': accessTokenIssuanceEnabled,
      'idTokenIssuanceEnabled': idTokenIssuanceEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenIssuanceEnabled: pulumi.decodeInput(
        map['accessTokenIssuanceEnabled'],
        pulumi.decodeBool,
      ),
      idTokenIssuanceEnabled: pulumi.decodeInput(
        map['idTokenIssuanceEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
