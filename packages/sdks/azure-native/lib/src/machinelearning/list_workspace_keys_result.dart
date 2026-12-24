// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWorkspaceKeys.
class const ListWorkspaceKeysResult({
  /// Primary authorization key for this workspace.
  final String? primaryToken,

  /// Secondary authorization key for this workspace.
  final String? secondaryToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryToken': ?primaryToken,
      'secondaryToken': ?secondaryToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryToken: pulumi.decodeOptional(
        map['primaryToken'],
        pulumi.decodeString,
      ),
      secondaryToken: pulumi.decodeOptional(
        map['secondaryToken'],
        pulumi.decodeString,
      ),
    );
  }
}
