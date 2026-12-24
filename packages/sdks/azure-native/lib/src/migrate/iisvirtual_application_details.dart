// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_path.dart';

/// IIS virtual application details.
class const IISVirtualApplicationDetails({
  /// Gets or sets the list of directories.
  final pulumi.Input<List<DirectoryPath>?>? directories,

  /// Second level entity for virtual directories.
  final pulumi.Input<DirectoryPath?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directories':
          ?pulumi.Input.mapOptionalInputValue<
            List<DirectoryPath>,
            List<Map<String, dynamic>>
          >(
            directories,
            (value) =>
                pulumi.Input.encodeList<DirectoryPath, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryPath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directories: pulumi.decodeOptionalInput(
        map['directories'],
        (value) => pulumi.decodeObjectList(value, DirectoryPath.fromMap),
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        DirectoryPath.fromMap,
      ),
    );
  }
}
