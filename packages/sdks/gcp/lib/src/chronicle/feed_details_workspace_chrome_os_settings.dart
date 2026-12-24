// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_workspace_chrome_os_settings_authentication.dart';

class const FeedDetailsWorkspaceChromeOsSettings({
  /// OAuth 2.0 JWT grant. See, https://tools.ietf.org/html/rfc7519
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceChromeOsSettingsAuthentication?>?
  authentication,

  /// Customer ID.
  final pulumi.Input<String?>? workspaceCustomerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceChromeOsSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'workspaceCustomerId': ?workspaceCustomerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsWorkspaceChromeOsSettingsAuthentication.fromMap,
      ),
      workspaceCustomerId: pulumi.decodeOptionalInput(
        map['workspaceCustomerId'],
        pulumi.decodeString,
      ),
    );
  }
}
