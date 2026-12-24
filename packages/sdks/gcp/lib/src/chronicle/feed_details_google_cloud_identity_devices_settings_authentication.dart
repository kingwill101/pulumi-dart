// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_google_cloud_identity_devices_settings_authentication_claims.dart';
import 'feed_details_google_cloud_identity_devices_settings_authentication_rs_credentials.dart';

class const FeedDetailsGoogleCloudIdentityDevicesSettingsAuthentication({
  /// Claims identifying a specific customer.
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsGoogleCloudIdentityDevicesSettingsAuthenticationClaims?
  >?
  claims,

  /// RS credentials.
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsGoogleCloudIdentityDevicesSettingsAuthenticationRsCredentials?
  >?
  rsCredentials,

  /// Token endpoint to get the OAuth token from.
  final pulumi.Input<String?>? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claims':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsGoogleCloudIdentityDevicesSettingsAuthenticationClaims,
            Map<String, dynamic>
          >(claims, (value) => value.toMap()),
      'rsCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsGoogleCloudIdentityDevicesSettingsAuthenticationRsCredentials,
            Map<String, dynamic>
          >(rsCredentials, (value) => value.toMap()),
      'tokenEndpoint': ?tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claims: pulumi.decodeOptionalObjectInput(
        map['claims'],
        FeedDetailsGoogleCloudIdentityDevicesSettingsAuthenticationClaims
            .fromMap,
      ),
      rsCredentials: pulumi.decodeOptionalObjectInput(
        map['rsCredentials'],
        FeedDetailsGoogleCloudIdentityDevicesSettingsAuthenticationRsCredentials
            .fromMap,
      ),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
