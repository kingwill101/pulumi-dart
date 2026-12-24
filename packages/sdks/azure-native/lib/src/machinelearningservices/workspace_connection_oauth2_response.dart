// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ClientId and ClientSecret are required. Other properties are optional
/// depending on each OAuth2 provider's implementation.
class const WorkspaceConnectionOAuth2Response({
  /// Required by Concur connection category
  final pulumi.Input<String?>? authUrl,

  /// Client id in the format of UUID
  final pulumi.Input<String?>? clientId,
  final pulumi.Input<String?>? clientSecret,

  /// Required by GoogleAdWords connection category
  final pulumi.Input<String?>? developerToken,
  final pulumi.Input<String?>? password,

  /// Required by GoogleBigQuery, GoogleAdWords, Hubspot, QuickBooks, Square, Xero, Zoho
  /// where user needs to get RefreshToken offline
  final pulumi.Input<String?>? refreshToken,

  /// Required by QuickBooks and Xero connection categories
  final pulumi.Input<String?>? tenantId,

  /// Concur, ServiceNow auth server AccessToken grant type is 'Password'
  /// which requires UsernamePassword
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authUrl': ?authUrl,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'developerToken': ?developerToken,
      'password': ?password,
      'refreshToken': ?refreshToken,
      'tenantId': ?tenantId,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authUrl: pulumi.decodeOptionalInput(map['authUrl'], pulumi.decodeString),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      developerToken: pulumi.decodeOptionalInput(
        map['developerToken'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
