// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VmwareSourceDetails message describes a specific source details for the vmware source type.
class const VmwareSourceDetailsVmmigrationV1alpha1({
  /// Input only. The credentials password. This is write only and can not be read in a GET operation.
  final pulumi.Input<String?>? password,

  /// The hostname of the vcenter.
  final pulumi.Input<String?>? resolvedVcenterHost,

  /// The thumbprint representing the certificate for the vcenter.
  final pulumi.Input<String?>? thumbprint,

  /// The credentials username.
  final pulumi.Input<String?>? username,

  /// The ip address of the vcenter this Source represents.
  final pulumi.Input<String?>? vcenterIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'resolvedVcenterHost': ?resolvedVcenterHost,
      'thumbprint': ?thumbprint,
      'username': ?username,
      'vcenterIp': ?vcenterIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      resolvedVcenterHost: pulumi.decodeOptionalInput(
        map['resolvedVcenterHost'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      vcenterIp: pulumi.decodeOptionalInput(
        map['vcenterIp'],
        pulumi.decodeString,
      ),
    );
  }
}
