// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_files_file_systems_file_system.dart';

/// {@template pulumi_s3_get_files_file_systems_get_files_file_systems_args_doc}
/// Arguments for getFilesFileSystems.
/// {@endtemplate}
/// {@macro pulumi_s3_get_files_file_systems_get_files_file_systems_args_doc}
class const GetFilesFileSystemsArgs({
  /// List of file systems. See `fileSystems` below.
  final pulumi.Input<List<GetFilesFileSystemsFileSystem>?>? fileSystems,

  /// Region where this data source will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystems':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFilesFileSystemsFileSystem>,
            List<Map<String, dynamic>>
          >(
            fileSystems,
            (value) =>
                pulumi.Input.encodeList<
                  GetFilesFileSystemsFileSystem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystems: pulumi.decodeOptionalInput(
        map['fileSystems'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFilesFileSystemsFileSystem.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
