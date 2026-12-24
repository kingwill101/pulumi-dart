// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'space_space_settings_custom_file_system_efs_file_system.dart';

class const SpaceSpaceSettingsCustomFileSystem({
  /// A custom file system in Amazon EFS. See `efsFileSystem` Block below.
  required final pulumi.Input<SpaceSpaceSettingsCustomFileSystemEfsFileSystem>
  efsFileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'efsFileSystem':
          pulumi.Input.mapInputValue<
            SpaceSpaceSettingsCustomFileSystemEfsFileSystem,
            Map<String, dynamic>
          >(efsFileSystem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      efsFileSystem: pulumi.decodeObjectInput(
        map['efsFileSystem'],
        SpaceSpaceSettingsCustomFileSystemEfsFileSystem.fromMap,
      ),
    );
  }
}
