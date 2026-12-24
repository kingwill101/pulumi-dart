// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VmwareSourceDetails message describes a specific source details for the vmware source type.
class const VmwareSourceDetailsResponseVmmigrationV1alpha1({
  /// Input only. The credentials password. This is write only and can not be read in a GET operation.
  required final pulumi.Input<String> password,

  /// The hostname of the vcenter.
  required final pulumi.Input<String> resolvedVcenterHost,

  /// The thumbprint representing the certificate for the vcenter.
  required final pulumi.Input<String> thumbprint,

  /// The credentials username.
  required final pulumi.Input<String> username,

  /// The ip address of the vcenter this Source represents.
  required final pulumi.Input<String> vcenterIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': password,
      'resolvedVcenterHost': resolvedVcenterHost,
      'thumbprint': thumbprint,
      'username': username,
      'vcenterIp': vcenterIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      resolvedVcenterHost: pulumi.decodeInput(
        map['resolvedVcenterHost'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
      vcenterIp: pulumi.decodeInput(map['vcenterIp'], pulumi.decodeString),
    );
  }
}
