// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_interface_security_group_association_network_interface_security_group_association_args_doc}
/// The set of arguments for NetworkInterfaceSecurityGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_network_network_interface_security_group_association_network_interface_security_group_association_args_doc}
class const NetworkInterfaceSecurityGroupAssociationArgs({
  /// The ID of the Network Interface. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkInterfaceId,

  /// The ID of the Network Security Group which should be attached to the Network Interface. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkSecurityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaceId': networkInterfaceId,
      'networkSecurityGroupId': networkSecurityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      networkSecurityGroupId: pulumi.decodeInput(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
