// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_workspace_chrome_os_settings_authentication_claims.dart';
import 'feed_details_workspace_chrome_os_settings_authentication_rs_credentials.dart';

class const FeedDetailsWorkspaceChromeOsSettingsAuthentication({
  /// Claims identifying a specific customer.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceChromeOsSettingsAuthenticationClaims?>?
  claims,

  /// RS credentials.
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsWorkspaceChromeOsSettingsAuthenticationRsCredentials?
  >?
  rsCredentials,

  /// Token endpoint to get the OAuth token from.
  final pulumi.Input<String?>? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claims':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceChromeOsSettingsAuthenticationClaims,
            Map<String, dynamic>
          >(claims, (value) => value.toMap()),
      'rsCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceChromeOsSettingsAuthenticationRsCredentials,
            Map<String, dynamic>
          >(rsCredentials, (value) => value.toMap()),
      'tokenEndpoint': ?tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claims: pulumi.decodeOptionalObjectInput(
        map['claims'],
        FeedDetailsWorkspaceChromeOsSettingsAuthenticationClaims.fromMap,
      ),
      rsCredentials: pulumi.decodeOptionalObjectInput(
        map['rsCredentials'],
        FeedDetailsWorkspaceChromeOsSettingsAuthenticationRsCredentials.fromMap,
      ),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
