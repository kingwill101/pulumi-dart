// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_network_interface_security_group_attachment_network_interface_security_group_attachment_args_doc}
/// The set of arguments for NetworkInterfaceSecurityGroupAttachment.
/// {@endtemplate}
/// {@macro pulumi_ec2_network_interface_security_group_attachment_network_interface_security_group_attachment_args_doc}
class const NetworkInterfaceSecurityGroupAttachmentArgs({
  /// ID of the network interface to attach to.
  required final pulumi.Input<String> networkInterfaceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the security group.
  required final pulumi.Input<String> securityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaceId': networkInterfaceId,
      'region': ?region,
      'securityGroupId': securityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
