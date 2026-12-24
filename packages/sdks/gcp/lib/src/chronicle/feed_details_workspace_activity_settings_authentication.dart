// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_workspace_activity_settings_authentication_claims.dart';
import 'feed_details_workspace_activity_settings_authentication_rs_credentials.dart';

class const FeedDetailsWorkspaceActivitySettingsAuthentication({
  /// Claims identifying a specific customer.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceActivitySettingsAuthenticationClaims?>?
  claims,

  /// RS credentials.
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsWorkspaceActivitySettingsAuthenticationRsCredentials?
  >?
  rsCredentials,

  /// Token endpoint to get the OAuth token from.
  final pulumi.Input<String?>? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claims':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceActivitySettingsAuthenticationClaims,
            Map<String, dynamic>
          >(claims, (value) => value.toMap()),
      'rsCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceActivitySettingsAuthenticationRsCredentials,
            Map<String, dynamic>
          >(rsCredentials, (value) => value.toMap()),
      'tokenEndpoint': ?tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claims: pulumi.decodeOptionalObjectInput(
        map['claims'],
        FeedDetailsWorkspaceActivitySettingsAuthenticationClaims.fromMap,
      ),
      rsCredentials: pulumi.decodeOptionalObjectInput(
        map['rsCredentials'],
        FeedDetailsWorkspaceActivitySettingsAuthenticationRsCredentials.fromMap,
      ),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
