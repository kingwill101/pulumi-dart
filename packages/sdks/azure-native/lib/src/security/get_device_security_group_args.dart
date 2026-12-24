// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_device_security_group_args_doc}
/// Arguments for getDeviceSecurityGroup.
/// {@endtemplate}
/// {@macro pulumi_security_get_device_security_group_args_doc}
class const GetDeviceSecurityGroupArgs({
  /// The name of the device security group. Note that the name of the device security group is case insensitive.
  required final pulumi.Input<String> deviceSecurityGroupName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceSecurityGroupName': deviceSecurityGroupName,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceSecurityGroupName: pulumi.decodeInput(
        map['deviceSecurityGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
