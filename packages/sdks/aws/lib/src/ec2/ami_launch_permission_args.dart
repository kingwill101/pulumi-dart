// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_ami_launch_permission_ami_launch_permission_args_doc}
/// The set of arguments for AmiLaunchPermission.
/// {@endtemplate}
/// {@macro pulumi_ec2_ami_launch_permission_ami_launch_permission_args_doc}
class const AmiLaunchPermissionArgs({
  /// AWS account ID for the launch permission.
  final pulumi.Input<String?>? accountId,

  /// Name of the group for the launch permission. Valid values: `"all"`.
  final pulumi.Input<String?>? group,

  /// ID of the AMI.
  required final pulumi.Input<String> imageId,

  /// ARN of an organization for the launch permission.
  final pulumi.Input<String?>? organizationArn,

  /// ARN of an organizational unit for the launch permission.
  final pulumi.Input<String?>? organizationalUnitArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'group': ?group,
      'imageId': imageId,
      'organizationArn': ?organizationArn,
      'organizationalUnitArn': ?organizationalUnitArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      imageId: pulumi.decodeInput(map['imageId'], pulumi.decodeString),
      organizationArn: pulumi.decodeOptionalInput(
        map['organizationArn'],
        pulumi.decodeString,
      ),
      organizationalUnitArn: pulumi.decodeOptionalInput(
        map['organizationalUnitArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
