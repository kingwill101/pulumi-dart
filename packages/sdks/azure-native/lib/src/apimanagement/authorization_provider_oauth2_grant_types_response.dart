// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authorization Provider oauth2 grant types settings
class const AuthorizationProviderOAuth2GrantTypesResponse({
  /// OAuth2 authorization code grant parameters
  final pulumi.Input<Map<String, String>?>? authorizationCode,

  /// OAuth2 client credential grant parameters
  final pulumi.Input<Map<String, String>?>? clientCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationCode': ?authorizationCode,
      'clientCredentials': ?clientCredentials,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationCode: pulumi.decodeOptionalInput(
        map['authorizationCode'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      clientCredentials: pulumi.decodeOptionalInput(
        map['clientCredentials'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
