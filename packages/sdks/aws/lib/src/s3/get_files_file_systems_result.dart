// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_files_file_systems_file_system.dart';

/// Result data returned by getFilesFileSystems.
class const GetFilesFileSystemsResult({
  /// List of file systems. See `fileSystems` below.
  final List<GetFilesFileSystemsFileSystem>? fileSystems,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystems': ?switch (fileSystems) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFilesFileSystemsFileSystem,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystems: pulumi.decodeOptional(
        map['fileSystems'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFilesFileSystemsFileSystem.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
