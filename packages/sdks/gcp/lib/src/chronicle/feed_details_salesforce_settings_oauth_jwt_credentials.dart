// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_salesforce_settings_oauth_jwt_credentials_claims.dart';
import 'feed_details_salesforce_settings_oauth_jwt_credentials_rs_credentials.dart';

class const FeedDetailsSalesforceSettingsOauthJwtCredentials({
  /// Claims identifying a specific customer.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsSalesforceSettingsOauthJwtCredentialsClaims?>?
  claims,

  /// RS credentials.
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsSalesforceSettingsOauthJwtCredentialsRsCredentials?
  >?
  rsCredentials,

  /// Token endpoint to get the OAuth token from.
  final pulumi.Input<String?>? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claims':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsSalesforceSettingsOauthJwtCredentialsClaims,
            Map<String, dynamic>
          >(claims, (value) => value.toMap()),
      'rsCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsSalesforceSettingsOauthJwtCredentialsRsCredentials,
            Map<String, dynamic>
          >(rsCredentials, (value) => value.toMap()),
      'tokenEndpoint': ?tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claims: pulumi.decodeOptionalObjectInput(
        map['claims'],
        FeedDetailsSalesforceSettingsOauthJwtCredentialsClaims.fromMap,
      ),
      rsCredentials: pulumi.decodeOptionalObjectInput(
        map['rsCredentials'],
        FeedDetailsSalesforceSettingsOauthJwtCredentialsRsCredentials.fromMap,
      ),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
