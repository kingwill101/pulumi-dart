// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_files_file_system_policy_files_file_system_policy_args_doc}
/// The set of arguments for FilesFileSystemPolicy.
/// {@endtemplate}
/// {@macro pulumi_s3_files_file_system_policy_files_file_system_policy_args_doc}
class const FilesFileSystemPolicyArgs({
  /// File system ID. Changing this value forces replacement.
  required final pulumi.Input<String> fileSystemId,

  /// JSON policy document.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemId': fileSystemId,
      'policy': policy,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
