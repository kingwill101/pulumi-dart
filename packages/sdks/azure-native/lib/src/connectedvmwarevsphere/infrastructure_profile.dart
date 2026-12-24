// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the vCenter infrastructure specific settings for the virtual machine.
class const InfrastructureProfile({
  /// Firmware type
  final pulumi.Input<dynamic>? firmwareType,

  /// Gets or sets the inventory Item ID for the virtual machine.
  final pulumi.Input<String?>? inventoryItemId,

  /// Gets or sets the SMBIOS UUID of the vm.
  final pulumi.Input<String?>? smbiosUuid,

  /// Gets or sets the ARM Id of the template resource to deploy the virtual machine.
  final pulumi.Input<String?>? templateId,

  /// Gets or sets the ARM Id of the vCenter resource in which this resource pool resides.
  final pulumi.Input<String?>? vCenterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firmwareType': ?firmwareType,
      'inventoryItemId': ?inventoryItemId,
      'smbiosUuid': ?smbiosUuid,
      'templateId': ?templateId,
      'vCenterId': ?vCenterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firmwareType: pulumi.decodeOptionalInput(
        map['firmwareType'],
        (value) => value,
      ),
      inventoryItemId: pulumi.decodeOptionalInput(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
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
