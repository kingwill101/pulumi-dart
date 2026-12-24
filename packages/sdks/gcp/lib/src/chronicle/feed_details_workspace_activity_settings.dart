// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_workspace_activity_settings_authentication.dart';

class const FeedDetailsWorkspaceActivitySettings({
  /// Applications.
  final pulumi.Input<List<String>?>? applications,

  /// OAuth 2.0 JWT grant. See, https://tools.ietf.org/html/rfc7519
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsWorkspaceActivitySettingsAuthentication?>?
  authentication,

  /// Customer ID.
  final pulumi.Input<String?>? workspaceCustomerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applications': ?applications,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsWorkspaceActivitySettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'workspaceCustomerId': ?workspaceCustomerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applications: pulumi.decodeOptionalInput(
        map['applications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsWorkspaceActivitySettingsAuthentication.fromMap,
      ),
      workspaceCustomerId: pulumi.decodeOptionalInput(
        map['workspaceCustomerId'],
        pulumi.decodeString,
      ),
    );
  }
}
