// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineManagerVirtualMachineInstanceInfrastructure({
  /// The type of checkpoint supported for the Virtual Machine. Possible values are `Disabled`, `Production`, `ProductionOnly` and `Standard`.
  final pulumi.Input<String?>? checkpointType,

  /// The ID of the System Center Virtual Machine Manager Cloud resource to use for deploying the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? systemCenterVirtualMachineManagerCloudId,

  /// The ID of the System Center Virtual Machine Manager Inventory Item for System Center Virtual Machine Manager Virtual Machine Instance. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? systemCenterVirtualMachineManagerInventoryItemId,

  /// The ID of the System Center Virtual Machine Manager Virtual Machine Template to use for deploying the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? systemCenterVirtualMachineManagerTemplateId,

  /// The ID of the System Center Virtual Machine Manager Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>?
  systemCenterVirtualMachineManagerVirtualMachineServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkpointType': ?checkpointType,
      'systemCenterVirtualMachineManagerCloudId':
          ?systemCenterVirtualMachineManagerCloudId,
      'systemCenterVirtualMachineManagerInventoryItemId':
          ?systemCenterVirtualMachineManagerInventoryItemId,
      'systemCenterVirtualMachineManagerTemplateId':
          ?systemCenterVirtualMachineManagerTemplateId,
      'systemCenterVirtualMachineManagerVirtualMachineServerId':
          ?systemCenterVirtualMachineManagerVirtualMachineServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkpointType: pulumi.decodeOptionalInput(
        map['checkpointType'],
        pulumi.decodeString,
      ),
      systemCenterVirtualMachineManagerCloudId: pulumi.decodeOptionalInput(
        map['systemCenterVirtualMachineManagerCloudId'],
        pulumi.decodeString,
      ),
      systemCenterVirtualMachineManagerInventoryItemId: pulumi
          .decodeOptionalInput(
            map['systemCenterVirtualMachineManagerInventoryItemId'],
            pulumi.decodeString,
          ),
      systemCenterVirtualMachineManagerTemplateId: pulumi.decodeOptionalInput(
        map['systemCenterVirtualMachineManagerTemplateId'],
        pulumi.decodeString,
      ),
      systemCenterVirtualMachineManagerVirtualMachineServerId: pulumi
          .decodeOptionalInput(
            map['systemCenterVirtualMachineManagerVirtualMachineServerId'],
            pulumi.decodeString,
          ),
    );
  }
}
