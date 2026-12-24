// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'files_access_point_root_directory_creation_permission.dart';

class const FilesAccessPointRootDirectory({
  /// Permissions to set when creating the root directory. See `creationPermissions` below. Changing this value forces replacement.
  final pulumi.Input<List<FilesAccessPointRootDirectoryCreationPermission>?>?
  creationPermissions,

  /// Root directory path. Changing this value forces replacement.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilesAccessPointRootDirectoryCreationPermission>,
            List<Map<String, dynamic>>
          >(
            creationPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  FilesAccessPointRootDirectoryCreationPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationPermissions: pulumi.decodeOptionalInput(
        map['creationPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          FilesAccessPointRootDirectoryCreationPermission.fromMap,
        ),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
