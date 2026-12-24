// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectedvmwarevsphere_get_virtual_machine_template_args_doc}
/// Arguments for getVirtualMachineTemplate.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_get_virtual_machine_template_args_doc}
class const GetVirtualMachineTemplateArgs({
  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the virtual machine template resource.
  required final pulumi.Input<String> virtualMachineTemplateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualMachineTemplateName': virtualMachineTemplateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualMachineTemplateName: pulumi.decodeInput(
        map['virtualMachineTemplateName'],
        pulumi.decodeString,
      ),
    );
  }
}
