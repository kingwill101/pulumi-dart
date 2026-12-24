// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_point_root_directory_creation_info.dart';

class const AccessPointRootDirectory({
  /// POSIX IDs and permissions to apply to the access point's Root Directory. See Creation Info below.
  final pulumi.Input<AccessPointRootDirectoryCreationInfo?>? creationInfo,

  /// Path on the EFS file system to expose as the root directory to NFS clients using the access point to access the EFS file system. A path can have up to four subdirectories. If the specified path does not exist, you are required to provide `creationInfo`.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPointRootDirectoryCreationInfo,
            Map<String, dynamic>
          >(creationInfo, (value) => value.toMap()),
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationInfo: pulumi.decodeOptionalObjectInput(
        map['creationInfo'],
        AccessPointRootDirectoryCreationInfo.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
