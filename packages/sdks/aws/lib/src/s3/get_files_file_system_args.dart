// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_get_files_file_system_get_files_file_system_args_doc}
/// Arguments for getFilesFileSystem.
/// {@endtemplate}
/// {@macro pulumi_s3_get_files_file_system_get_files_file_system_args_doc}
class const GetFilesFileSystemArgs({
  /// Identifier of the file system.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> id,

  /// Region where this data source will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
