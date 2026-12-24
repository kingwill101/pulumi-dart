// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_workspace_mobile_settings_authentication.dart';

class const FeedDetailsWorkspaceMobileSettings({
  /// OAuth 2.0 JWT grant. See, https://tools.ietf.org/html/rfc7519
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceMobileSettingsAuthentication?>?
  authentication,

  /// Customer ID.
  final pulumi.Input<String?>? workspaceCustomerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceMobileSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'workspaceCustomerId': ?workspaceCustomerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsWorkspaceMobileSettingsAuthentication.fromMap,
      ),
      workspaceCustomerId: pulumi.decodeOptionalInput(
        map['workspaceCustomerId'],
        pulumi.decodeString,
      ),
    );
  }
}
