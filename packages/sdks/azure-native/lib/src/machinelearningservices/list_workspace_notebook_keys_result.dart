// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWorkspaceNotebookKeys.
class const ListWorkspaceNotebookKeysResult({
  /// The primary access key of the Notebook
  final String? primaryAccessKey,

  /// The secondary access key of the Notebook
  final String? secondaryAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryAccessKey': ?primaryAccessKey,
      'secondaryAccessKey': ?secondaryAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryAccessKey: pulumi.decodeOptional(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptional(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
