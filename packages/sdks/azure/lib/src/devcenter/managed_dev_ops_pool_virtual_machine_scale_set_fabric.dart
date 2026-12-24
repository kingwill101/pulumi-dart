// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_dev_ops_pool_virtual_machine_scale_set_fabric_image.dart';
import 'managed_dev_ops_pool_virtual_machine_scale_set_fabric_security.dart';
import 'managed_dev_ops_pool_virtual_machine_scale_set_fabric_storage.dart';

class const ManagedDevOpsPoolVirtualMachineScaleSetFabric({
  /// One or more `image` blocks as defined below.
  required final pulumi.Input<
    List<ManagedDevOpsPoolVirtualMachineScaleSetFabricImage>
  >
  images,

  /// The storage account type for the OS disk. Possible values are `Premium`, `Standard`, and `StandardSSD`. Defaults to `Standard`.
  final pulumi.Input<String?>? osDiskStorageAccountType,

  /// A `security` block as defined below.
  final pulumi.Input<ManagedDevOpsPoolVirtualMachineScaleSetFabricSecurity?>?
  security,

  /// The Azure SKU name of the machines in the pool.
  ///
  /// &gt; **Note:** Please refer to the [Microsoft Documentation](https://learn.microsoft.com/azure/devops/managed-devops-pools/configure-pool-settings?view=azure-devops&tabs=azure-portal#agent-size) for more information about available SKUs.
  required final pulumi.Input<String> skuName,

  /// A `storage` block as defined below.
  final pulumi.Input<ManagedDevOpsPoolVirtualMachineScaleSetFabricStorage?>?
  storage,

  /// The subnet ID on which to put all machines created in the pool.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'images':
          pulumi.Input.mapInputValue<
            List<ManagedDevOpsPoolVirtualMachineScaleSetFabricImage>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedDevOpsPoolVirtualMachineScaleSetFabricImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osDiskStorageAccountType': ?osDiskStorageAccountType,
      'security':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolVirtualMachineScaleSetFabricSecurity,
            Map<String, dynamic>
          >(security, (value) => value.toMap()),
      'skuName': skuName,
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolVirtualMachineScaleSetFabricStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      images: pulumi.decodeInput(
        map['images'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedDevOpsPoolVirtualMachineScaleSetFabricImage.fromMap,
        ),
      ),
      osDiskStorageAccountType: pulumi.decodeOptionalInput(
        map['osDiskStorageAccountType'],
        pulumi.decodeString,
      ),
      security: pulumi.decodeOptionalObjectInput(
        map['security'],
        ManagedDevOpsPoolVirtualMachineScaleSetFabricSecurity.fromMap,
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        ManagedDevOpsPoolVirtualMachineScaleSetFabricStorage.fromMap,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
