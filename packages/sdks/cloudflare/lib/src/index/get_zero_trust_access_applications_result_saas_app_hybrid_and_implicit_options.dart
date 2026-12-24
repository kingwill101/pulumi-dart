// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultSaasAppHybridAndImplicitOptions({
  /// If an Access Token should be returned from the OIDC Authorization endpoint
  required final pulumi.Input<bool> returnAccessTokenFromAuthorizationEndpoint,

  /// If an ID Token should be returned from the OIDC Authorization endpoint
  required final pulumi.Input<bool> returnIdTokenFromAuthorizationEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'returnAccessTokenFromAuthorizationEndpoint':
          returnAccessTokenFromAuthorizationEndpoint,
      'returnIdTokenFromAuthorizationEndpoint':
          returnIdTokenFromAuthorizationEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      returnAccessTokenFromAuthorizationEndpoint: pulumi.decodeInput(
        map['returnAccessTokenFromAuthorizationEndpoint'],
        pulumi.decodeBool,
      ),
      returnIdTokenFromAuthorizationEndpoint: pulumi.decodeInput(
        map['returnIdTokenFromAuthorizationEndpoint'],
        pulumi.decodeBool,
      ),
    );
  }
}
