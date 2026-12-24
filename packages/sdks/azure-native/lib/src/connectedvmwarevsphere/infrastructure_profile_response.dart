// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the vCenter infrastructure specific settings for the virtual machine.
class const InfrastructureProfileResponse({
  /// Gets the name of the corresponding resource in Kubernetes.
  required final pulumi.Input<String> customResourceName,

  /// Firmware type
  final pulumi.Input<String?>? firmwareType,

  /// Gets or sets the folder path of the vm.
  required final pulumi.Input<String> folderPath,

  /// Gets or sets the instance uuid of the vm.
  required final pulumi.Input<String> instanceUuid,

  /// Gets or sets the inventory Item ID for the virtual machine.
  final pulumi.Input<String?>? inventoryItemId,

  /// Gets or sets the vCenter Managed Object name for the virtual machine.
  required final pulumi.Input<String> moName,

  /// Gets or sets the vCenter MoRef (Managed Object Reference) ID for the virtual machine.
  required final pulumi.Input<String> moRefId,

  /// Gets or sets the SMBIOS UUID of the vm.
  final pulumi.Input<String?>? smbiosUuid,

  /// Gets or sets the ARM Id of the template resource to deploy the virtual machine.
  final pulumi.Input<String?>? templateId,

  /// Gets or sets the ARM Id of the vCenter resource in which this resource pool resides.
  final pulumi.Input<String?>? vCenterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResourceName': customResourceName,
      'firmwareType': ?firmwareType,
      'folderPath': folderPath,
      'instanceUuid': instanceUuid,
      'inventoryItemId': ?inventoryItemId,
      'moName': moName,
      'moRefId': moRefId,
      'smbiosUuid': ?smbiosUuid,
      'templateId': ?templateId,
      'vCenterId': ?vCenterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResourceName: pulumi.decodeInput(
        map['customResourceName'],
        pulumi.decodeString,
      ),
      firmwareType: pulumi.decodeOptionalInput(
        map['firmwareType'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeInput(map['folderPath'], pulumi.decodeString),
      instanceUuid: pulumi.decodeInput(
        map['instanceUuid'],
        pulumi.decodeString,
      ),
      inventoryItemId: pulumi.decodeOptionalInput(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      moName: pulumi.decodeInput(map['moName'], pulumi.decodeString),
      moRefId: pulumi.decodeInput(map['moRefId'], pulumi.decodeString),
      smbiosUuid: pulumi.decodeOptionalInput(
        map['smbiosUuid'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      vCenterId: pulumi.decodeOptionalInput(
        map['vCenterId'],
        pulumi.decodeString,
      ),
    );
  }
}
