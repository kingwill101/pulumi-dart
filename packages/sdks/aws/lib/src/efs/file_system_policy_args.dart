// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_efs_file_system_policy_file_system_policy_args_doc}
/// The set of arguments for FileSystemPolicy.
/// {@endtemplate}
/// {@macro pulumi_efs_file_system_policy_file_system_policy_args_doc}
class const FileSystemPolicyArgs({
  /// A flag to indicate whether to bypass the `aws.efs.FileSystemPolicy` lockout safety check. The policy lockout safety check determines whether the policy in the request will prevent the principal making the request will be locked out from making future `PutFileSystemPolicy` requests on the file system. Set `bypassPolicyLockoutSafetyCheck` to `true` only when you intend to prevent the principal that is making the request from making a subsequent `PutFileSystemPolicy` request on the file system. The default value is `false`.
  final pulumi.Input<bool?>? bypassPolicyLockoutSafetyCheck,

  /// The ID of the EFS file system.
  required final pulumi.Input<String> fileSystemId,

  /// The JSON formatted file system policy for the EFS file system. see [Docs](https://docs.aws.amazon.com/efs/latest/ug/access-control-overview.html#access-control-manage-access-intro-resource-policies) for more info.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassPolicyLockoutSafetyCheck': ?bypassPolicyLockoutSafetyCheck,
      'fileSystemId': fileSystemId,
      'policy': policy,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassPolicyLockoutSafetyCheck: pulumi.decodeOptionalInput(
        map['bypassPolicyLockoutSafetyCheck'],
        pulumi.decodeBool,
      ),
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
