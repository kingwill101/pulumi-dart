// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_quicksight_account_custom_permission_account_custom_permission_args_doc}
/// The set of arguments for AccountCustomPermission.
/// {@endtemplate}
/// {@macro pulumi_quicksight_account_custom_permission_account_custom_permission_args_doc}
class const AccountCustomPermissionArgs({
  /// AWS account ID. Defaults to the account ID determined from the provider configuration.
  final pulumi.Input<String?>? awsAccountId,

  /// Name of the custom permissions profile to apply to the account.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> customPermissionsName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'customPermissionsName': customPermissionsName,
      'region': ?region,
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
