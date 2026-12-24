// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspaceSharedKeys.
class const GetWorkspaceSharedKeysResult({
  /// The primary shared key of a workspace.
  final String? primarySharedKey,

  /// The secondary shared key of a workspace.
  final String? secondarySharedKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primarySharedKey': ?primarySharedKey,
      'secondarySharedKey': ?secondarySharedKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primarySharedKey: pulumi.decodeOptional(
        map['primarySharedKey'],
        pulumi.decodeString,
      ),
      secondarySharedKey: pulumi.decodeOptional(
        map['secondarySharedKey'],
        pulumi.decodeString,
      ),
    );
  }
}
