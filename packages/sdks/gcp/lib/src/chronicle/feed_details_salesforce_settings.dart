// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_salesforce_settings_oauth_jwt_credentials.dart';
import 'feed_details_salesforce_settings_oauth_password_grant_auth.dart';

class const FeedDetailsSalesforceSettings({
  /// API hostname.
  final pulumi.Input<String?>? hostname,

  /// OAuth 2.0 JWT grant. See, https://tools.ietf.org/html/rfc7519
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsSalesforceSettingsOauthJwtCredentials?>?
  oauthJwtCredentials,

  /// OAuth 2.0 password grant. See https://tools.ietf.org/html/rfc6749.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsSalesforceSettingsOauthPasswordGrantAuth?>?
  oauthPasswordGrantAuth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': ?hostname,
      'oauthJwtCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsSalesforceSettingsOauthJwtCredentials,
            Map<String, dynamic>
          >(oauthJwtCredentials, (value) => value.toMap()),
      'oauthPasswordGrantAuth':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsSalesforceSettingsOauthPasswordGrantAuth,
            Map<String, dynamic>
          >(oauthPasswordGrantAuth, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      oauthJwtCredentials: pulumi.decodeOptionalObjectInput(
        map['oauthJwtCredentials'],
        FeedDetailsSalesforceSettingsOauthJwtCredentials.fromMap,
      ),
      oauthPasswordGrantAuth: pulumi.decodeOptionalObjectInput(
        map['oauthPasswordGrantAuth'],
        FeedDetailsSalesforceSettingsOauthPasswordGrantAuth.fromMap,
      ),
    );
  }
}
