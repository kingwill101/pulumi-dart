// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getActiveFolder.
class const GetActiveFolderResult({
  final String? apiMethod,
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The resource name of the Folder. This uniquely identifies the folder.
  final String? name,
  final String? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiMethod': ?apiMethod,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiMethod: pulumi.decodeOptional(map['apiMethod'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
    );
  }
}
