// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of Databricks
class const DatabricksPropertiesResponse({
  /// Databricks access token
  final pulumi.Input<String?>? databricksAccessToken,

  /// Workspace Url
  final pulumi.Input<String?>? workspaceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databricksAccessToken': ?databricksAccessToken,
      'workspaceUrl': ?workspaceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databricksAccessToken: pulumi.decodeOptionalInput(
        map['databricksAccessToken'],
        pulumi.decodeString,
      ),
      workspaceUrl: pulumi.decodeOptionalInput(
        map['workspaceUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
