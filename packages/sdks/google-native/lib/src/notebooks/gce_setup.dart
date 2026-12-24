// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_notebooks_v2.dart';
import 'boot_disk.dart';
import 'container_image_notebooks_v2.dart';
import 'data_disk.dart';
import 'gpudriver_config.dart';
import 'network_interface.dart';
import 'service_account.dart';
import 'shielded_instance_config_notebooks_v2.dart';
import 'vm_image_notebooks_v2.dart';

/// The definition of how to configure a VM instance outside of Resources and Identity.
class const GceSetup({
  /// Optional. The hardware accelerators used on this instance. If you use accelerators, make sure that your configuration has [enough vCPUs and memory to support the `machine_type` you have selected](https://cloud.google.com/compute/docs/gpus/#gpus-list). Currently supports only one accelerator configuration.
  final pulumi.Input<List<AcceleratorConfigNotebooksV2>?>? acceleratorConfigs,

  /// Optional. The boot disk for the VM.
  final pulumi.Input<BootDisk?>? bootDisk,

  /// Optional. Use a container image to start the notebook instance.
  final pulumi.Input<ContainerImageNotebooksV2?>? containerImage,

  /// Optional. Data disks attached to the VM instance. Currently supports only one data disk.
  final pulumi.Input<List<DataDisk>?>? dataDisks,

  /// Optional. If true, no external IP will be assigned to this VM instance.
  final pulumi.Input<bool?>? disablePublicIp,

  /// Optional. Flag to enable ip forwarding or not, default false/off. https://cloud.google.com/vpc/docs/using-routes#canipforward
  final pulumi.Input<bool?>? enableIpForwarding,

  /// Optional. Configuration for GPU drivers.
  final pulumi.Input<GPUDriverConfig?>? gpuDriverConfig,

  /// Optional. The machine type of the VM instance. https://cloud.google.com/compute/docs/machine-resource
  final pulumi.Input<String?>? machineType,

  /// Optional. Custom metadata to apply to this instance.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Optional. The network interfaces for the VM. Supports only one interface.
  final pulumi.Input<List<NetworkInterface>?>? networkInterfaces,

  /// Optional. The service account that serves as an identity for the VM instance. Currently supports only one service account.
  final pulumi.Input<List<ServiceAccount>?>? serviceAccounts,

  /// Optional. Shielded VM configuration. [Images using supported Shielded VM features](https://cloud.google.com/compute/docs/instances/modifying-shielded-vm).
  final pulumi.Input<ShieldedInstanceConfigNotebooksV2?>?
  shieldedInstanceConfig,

  /// Optional. The Compute Engine tags to add to runtime (see [Tagging instances](https://cloud.google.com/compute/docs/label-or-tag-resources#tags)).
  final pulumi.Input<List<String>?>? tags,

  /// Optional. Use a Compute Engine VM image to start the notebook instance.
  final pulumi.Input<VmImageNotebooksV2?>? vmImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AcceleratorConfigNotebooksV2>,
            List<Map<String, dynamic>>
          >(
            acceleratorConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigNotebooksV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootDisk':
          ?pulumi.Input.mapOptionalInputValue<BootDisk, Map<String, dynamic>>(
            bootDisk,
            (value) => value.toMap(),
          ),
      'containerImage':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerImageNotebooksV2,
            Map<String, dynamic>
          >(containerImage, (value) => value.toMap()),
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataDisk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) => pulumi.Input.encodeList<DataDisk, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'disablePublicIp': ?disablePublicIp,
      'enableIpForwarding': ?enableIpForwarding,
      'gpuDriverConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GPUDriverConfig,
            Map<String, dynamic>
          >(gpuDriverConfig, (value) => value.toMap()),
      'machineType': ?machineType,
      'metadata': ?metadata,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<NetworkInterface, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'serviceAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAccount>,
            List<Map<String, dynamic>>
          >(
            serviceAccounts,
            (value) =>
                pulumi.Input.encodeList<ServiceAccount, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ShieldedInstanceConfigNotebooksV2,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'tags': ?tags,
      'vmImage':
          ?pulumi.Input.mapOptionalInputValue<
            VmImageNotebooksV2,
            Map<String, dynamic>
          >(vmImage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorConfigs: pulumi.decodeOptionalInput(
        map['acceleratorConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AcceleratorConfigNotebooksV2.fromMap,
        ),
      ),
      bootDisk: pulumi.decodeOptionalObjectInput(
        map['bootDisk'],
        BootDisk.fromMap,
      ),
      containerImage: pulumi.decodeOptionalObjectInput(
        map['containerImage'],
        ContainerImageNotebooksV2.fromMap,
      ),
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, DataDisk.fromMap),
      ),
      disablePublicIp: pulumi.decodeOptionalInput(
        map['disablePublicIp'],
        pulumi.decodeBool,
      ),
      enableIpForwarding: pulumi.decodeOptionalInput(
        map['enableIpForwarding'],
        pulumi.decodeBool,
      ),
      gpuDriverConfig: pulumi.decodeOptionalObjectInput(
        map['gpuDriverConfig'],
        GPUDriverConfig.fromMap,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(value, NetworkInterface.fromMap),
      ),
      serviceAccounts: pulumi.decodeOptionalInput(
        map['serviceAccounts'],
        (value) => pulumi.decodeObjectList(value, ServiceAccount.fromMap),
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigNotebooksV2.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vmImage: pulumi.decodeOptionalObjectInput(
        map['vmImage'],
        VmImageNotebooksV2.fromMap,
      ),
    );
  }
}
