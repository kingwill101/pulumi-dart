// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_files_access_point_root_directory_creation_permission.dart';

class const GetFilesAccessPointRootDirectory({
  /// Permissions set when the root directory was created. See `creationPermissions` below.
  final pulumi.Input<List<GetFilesAccessPointRootDirectoryCreationPermission>?>?
  creationPermissions,

  /// Root directory path.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFilesAccessPointRootDirectoryCreationPermission>,
            List<Map<String, dynamic>>
          >(
            creationPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFilesAccessPointRootDirectoryCreationPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationPermissions: pulumi.decodeOptionalInput(
        map['creationPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFilesAccessPointRootDirectoryCreationPermission.fromMap,
        ),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
