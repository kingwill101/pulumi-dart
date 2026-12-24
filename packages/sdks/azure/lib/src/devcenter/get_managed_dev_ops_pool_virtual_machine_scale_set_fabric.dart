// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_dev_ops_pool_virtual_machine_scale_set_fabric_image.dart';
import 'get_managed_dev_ops_pool_virtual_machine_scale_set_fabric_security.dart';
import 'get_managed_dev_ops_pool_virtual_machine_scale_set_fabric_storage.dart';

class const GetManagedDevOpsPoolVirtualMachineScaleSetFabric({
  /// One or more `image` blocks as defined below.
  required final pulumi.Input<
    List<GetManagedDevOpsPoolVirtualMachineScaleSetFabricImage>
  >
  images,

  /// The storage account type for the OS disk.
  required final pulumi.Input<String> osDiskStorageAccountType,

  /// A `security` block as defined below.
  required final pulumi.Input<
    List<GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurity>
  >
  securities,

  /// The Azure SKU of the machines in the pool.
  required final pulumi.Input<String> skuName,

  /// A `storage` block as defined below.
  required final pulumi.Input<
    List<GetManagedDevOpsPoolVirtualMachineScaleSetFabricStorage>
  >
  storages,

  /// The ID of the subnet associated with the Managed DevOps Pool.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'images':
          pulumi.Input.mapInputValue<
            List<GetManagedDevOpsPoolVirtualMachineScaleSetFabricImage>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolVirtualMachineScaleSetFabricImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osDiskStorageAccountType': osDiskStorageAccountType,
      'securities':
          pulumi.Input.mapInputValue<
            List<GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurity>,
            List<Map<String, dynamic>>
          >(
            securities,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'skuName': skuName,
      'storages':
          pulumi.Input.mapInputValue<
            List<GetManagedDevOpsPoolVirtualMachineScaleSetFabricStorage>,
            List<Map<String, dynamic>>
          >(
            storages,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolVirtualMachineScaleSetFabricStorage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      images: pulumi.decodeInput(
        map['images'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolVirtualMachineScaleSetFabricImage.fromMap,
        ),
      ),
      osDiskStorageAccountType: pulumi.decodeInput(
        map['osDiskStorageAccountType'],
        pulumi.decodeString,
      ),
      securities: pulumi.decodeInput(
        map['securities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolVirtualMachineScaleSetFabricSecurity.fromMap,
        ),
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      storages: pulumi.decodeInput(
        map['storages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolVirtualMachineScaleSetFabricStorage.fromMap,
        ),
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
