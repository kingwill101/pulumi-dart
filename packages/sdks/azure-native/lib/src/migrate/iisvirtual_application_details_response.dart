// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_path_response.dart';

/// IIS virtual application details.
class const IISVirtualApplicationDetailsResponse({
  /// Gets or sets the list of directories.
  final pulumi.Input<List<DirectoryPathResponse>?>? directories,

  /// Gets the ID.
  required final pulumi.Input<String> id,

  /// Gets a value indicating whether the application corresponds to a directory.
  required final pulumi.Input<bool> isVirtualDirectory,

  /// Second level entity for virtual directories.
  final pulumi.Input<DirectoryPathResponse?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directories':
          ?pulumi.Input.mapOptionalInputValue<
            List<DirectoryPathResponse>,
            List<Map<String, dynamic>>
          >(
            directories,
            (value) =>
                pulumi.Input.encodeList<
                  DirectoryPathResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'isVirtualDirectory': isVirtualDirectory,
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryPathResponse,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directories: pulumi.decodeOptionalInput(
        map['directories'],
        (value) =>
            pulumi.decodeObjectList(value, DirectoryPathResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isVirtualDirectory: pulumi.decodeInput(
        map['isVirtualDirectory'],
        pulumi.decodeBool,
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        DirectoryPathResponse.fromMap,
      ),
    );
  }
}
