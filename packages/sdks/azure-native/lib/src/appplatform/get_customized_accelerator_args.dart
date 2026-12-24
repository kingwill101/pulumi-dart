// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_customized_accelerator_args_doc}
/// Arguments for getCustomizedAccelerator.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_customized_accelerator_args_doc}
class const GetCustomizedAcceleratorArgs({
  /// The name of the application accelerator.
  required final pulumi.Input<String> applicationAcceleratorName,

  /// The name of the customized accelerator.
  required final pulumi.Input<String> customizedAcceleratorName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationAcceleratorName': applicationAcceleratorName,
      'customizedAcceleratorName': customizedAcceleratorName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationAcceleratorName: pulumi.decodeInput(
        map['applicationAcceleratorName'],
        pulumi.decodeString,
      ),
      customizedAcceleratorName: pulumi.decodeInput(
        map['customizedAcceleratorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
