// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWorkspaceStorageAccountKeys.
class const ListWorkspaceStorageAccountKeysResult({
  /// The access key of the storage
  final String? userStorageKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userStorageKey': ?userStorageKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userStorageKey: pulumi.decodeOptional(
        map['userStorageKey'],
        pulumi.decodeString,
      ),
    );
  }
}
