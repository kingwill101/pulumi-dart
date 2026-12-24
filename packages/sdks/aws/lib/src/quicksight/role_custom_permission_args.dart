// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_quicksight_role_custom_permission_role_custom_permission_args_doc}
/// The set of arguments for RoleCustomPermission.
/// {@endtemplate}
/// {@macro pulumi_quicksight_role_custom_permission_role_custom_permission_args_doc}
class const RoleCustomPermissionArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Custom permissions profile name.
  required final pulumi.Input<String> customPermissionsName,

  /// Namespace containing the role. Defaults to `default`.
  final pulumi.Input<String?>? namespace,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Role. Valid values are `ADMIN`, `AUTHOR`, `READER`, `ADMIN_PRO`, `AUTHOR_PRO`, and `READER_PRO`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'customPermissionsName': customPermissionsName,
      'namespace': ?namespace,
      'region': ?region,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      customPermissionsName: pulumi.decodeInput(
        map['customPermissionsName'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
