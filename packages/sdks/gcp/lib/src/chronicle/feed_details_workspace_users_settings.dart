// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_workspace_users_settings_authentication.dart';

class const FeedDetailsWorkspaceUsersSettings({
  /// OAuth 2.0 JWT grant. See, https://tools.ietf.org/html/rfc7519
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceUsersSettingsAuthentication?>?
  authentication,

  /// Projection Type.
  /// Possible values:
  /// BASIC_PROJECTION
  /// FULL_PROJECTION
  final pulumi.Input<String?>? projectionType,

  /// Customer ID.
  final pulumi.Input<String?>? workspaceCustomerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceUsersSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'projectionType': ?projectionType,
      'workspaceCustomerId': ?workspaceCustomerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsWorkspaceUsersSettingsAuthentication.fromMap,
      ),
      projectionType: pulumi.decodeOptionalInput(
        map['projectionType'],
        pulumi.decodeString,
      ),
      workspaceCustomerId: pulumi.decodeOptionalInput(
        map['workspaceCustomerId'],
        pulumi.decodeString,
      ),
    );
  }
}
