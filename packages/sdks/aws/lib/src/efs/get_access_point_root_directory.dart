// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_point_root_directory_creation_info.dart';

class const GetAccessPointRootDirectory({
  /// Single element list containing information on the creation permissions of the directory
  required final pulumi.Input<List<GetAccessPointRootDirectoryCreationInfo>>
  creationInfos,

  /// Path exposed as the root directory
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationInfos':
          pulumi.Input.mapInputValue<
            List<GetAccessPointRootDirectoryCreationInfo>,
            List<Map<String, dynamic>>
          >(
            creationInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccessPointRootDirectoryCreationInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationInfos: pulumi.decodeInput(
        map['creationInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccessPointRootDirectoryCreationInfo.fromMap,
        ),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
