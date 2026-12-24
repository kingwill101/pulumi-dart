// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_folders_folder.dart';

/// Result data returned by getFolders.
class const GetFoldersResult({
  /// A list of folders matching the provided filter. Structure is defined below.
  final List<GetFoldersFolder>? folders,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? parentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folders': ?switch (folders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFoldersFolder, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'parentId': ?parentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folders: pulumi.decodeOptional(
        map['folders'],
        (value) => pulumi.decodeObjectList(value, GetFoldersFolder.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parentId: pulumi.decodeOptional(map['parentId'], pulumi.decodeString),
    );
  }
}
