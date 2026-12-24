// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_google_cloud_identity_device_users_settings_authentication.dart';

class const FeedDetailsGoogleCloudIdentityDeviceUsersSettings({
  /// OAuth 2.0 JWT grant. See, https://tools.ietf.org/html/rfc7519
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsGoogleCloudIdentityDeviceUsersSettingsAuthentication?
  >?
  authentication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsGoogleCloudIdentityDeviceUsersSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsGoogleCloudIdentityDeviceUsersSettingsAuthentication.fromMap,
      ),
    );
  }
}
