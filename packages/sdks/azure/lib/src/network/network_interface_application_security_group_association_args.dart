// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_interface_application_security_group_association_network_interface_application_security_group_association_args_doc}
/// The set of arguments for NetworkInterfaceApplicationSecurityGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_network_network_interface_application_security_group_association_network_interface_application_security_group_association_args_doc}
class const NetworkInterfaceApplicationSecurityGroupAssociationArgs({
  /// The ID of the Application Security Group which this Network Interface which should be connected to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationSecurityGroupId,

  /// The ID of the Network Interface. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationSecurityGroupId': applicationSecurityGroupId,
      'networkInterfaceId': networkInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationSecurityGroupId: pulumi.decodeInput(
        map['applicationSecurityGroupId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
