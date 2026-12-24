// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_google_cloud_identity_devices_settings_authentication.dart';

class const FeedDetailsGoogleCloudIdentityDevicesSettings({
  /// API Version
  final pulumi.Input<String?>? apiVersion,

  /// OAuth 2.0 JWT grant. See, https://tools.ietf.org/html/rfc7519
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsGoogleCloudIdentityDevicesSettingsAuthentication?
  >?
  authentication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsGoogleCloudIdentityDevicesSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsGoogleCloudIdentityDevicesSettingsAuthentication.fromMap,
      ),
    );
  }
}
