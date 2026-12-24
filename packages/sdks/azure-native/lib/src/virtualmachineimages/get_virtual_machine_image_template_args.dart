// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_virtualmachineimages_get_virtual_machine_image_template_args_doc}
/// Arguments for getVirtualMachineImageTemplate.
/// {@endtemplate}
/// {@macro pulumi_virtualmachineimages_get_virtual_machine_image_template_args_doc}
class const GetVirtualMachineImageTemplateArgs({
  /// The name of the image Template
  required final pulumi.Input<String> imageTemplateName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageTemplateName': imageTemplateName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageTemplateName: pulumi.decodeInput(
        map['imageTemplateName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
