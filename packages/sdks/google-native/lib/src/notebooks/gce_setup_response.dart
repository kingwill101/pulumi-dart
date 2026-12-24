// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_config_response_notebooks_v2.dart';
import 'boot_disk_response.dart';
import 'container_image_response_notebooks_v2.dart';
import 'data_disk_response.dart';
import 'gpudriver_config_response.dart';
import 'network_interface_response.dart';
import 'service_account_response.dart';
import 'shielded_instance_config_response_notebooks_v2.dart';
import 'vm_image_response_notebooks_v2.dart';

/// The definition of how to configure a VM instance outside of Resources and Identity.
class const GceSetupResponse({
  /// Optional. The hardware accelerators used on this instance. If you use accelerators, make sure that your configuration has [enough vCPUs and memory to support the `machine_type` you have selected](https://cloud.google.com/compute/docs/gpus/#gpus-list). Currently supports only one accelerator configuration.
  required final pulumi.Input<List<AcceleratorConfigResponseNotebooksV2>>
  acceleratorConfigs,

  /// Optional. The boot disk for the VM.
  required final pulumi.Input<BootDiskResponse> bootDisk,

  /// Optional. Use a container image to start the notebook instance.
  required final pulumi.Input<ContainerImageResponseNotebooksV2> containerImage,

  /// Optional. Data disks attached to the VM instance. Currently supports only one data disk.
  required final pulumi.Input<List<DataDiskResponse>> dataDisks,

  /// Optional. If true, no external IP will be assigned to this VM instance.
  required final pulumi.Input<bool> disablePublicIp,

  /// Optional. Flag to enable ip forwarding or not, default false/off. https://cloud.google.com/vpc/docs/using-routes#canipforward
  required final pulumi.Input<bool> enableIpForwarding,

  /// Optional. Configuration for GPU drivers.
  required final pulumi.Input<GPUDriverConfigResponse> gpuDriverConfig,

  /// Optional. The machine type of the VM instance. https://cloud.google.com/compute/docs/machine-resource
  required final pulumi.Input<String> machineType,

  /// Optional. Custom metadata to apply to this instance.
  required final pulumi.Input<Map<String, String>> metadata,

  /// Optional. The network interfaces for the VM. Supports only one interface.
  required final pulumi.Input<List<NetworkInterfaceResponse>> networkInterfaces,

  /// Optional. The service account that serves as an identity for the VM instance. Currently supports only one service account.
  required final pulumi.Input<List<ServiceAccountResponse>> serviceAccounts,

  /// Optional. Shielded VM configuration. [Images using supported Shielded VM features](https://cloud.google.com/compute/docs/instances/modifying-shielded-vm).
  required final pulumi.Input<ShieldedInstanceConfigResponseNotebooksV2>
  shieldedInstanceConfig,

  /// Optional. The Compute Engine tags to add to runtime (see [Tagging instances](https://cloud.google.com/compute/docs/label-or-tag-resources#tags)).
  required final pulumi.Input<List<String>> tags,

  /// Optional. Use a Compute Engine VM image to start the notebook instance.
  required final pulumi.Input<VmImageResponseNotebooksV2> vmImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorConfigs':
          pulumi.Input.mapInputValue<
            List<AcceleratorConfigResponseNotebooksV2>,
            List<Map<String, dynamic>>
          >(
            acceleratorConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AcceleratorConfigResponseNotebooksV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootDisk':
          pulumi.Input.mapInputValue<BootDiskResponse, Map<String, dynamic>>(
            bootDisk,
            (value) => value.toMap(),
          ),
      'containerImage':
          pulumi.Input.mapInputValue<
            ContainerImageResponseNotebooksV2,
            Map<String, dynamic>
          >(containerImage, (value) => value.toMap()),
      'dataDisks':
          pulumi.Input.mapInputValue<
            List<DataDiskResponse>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<DataDiskResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'disablePublicIp': disablePublicIp,
      'enableIpForwarding': enableIpForwarding,
      'gpuDriverConfig':
          pulumi.Input.mapInputValue<
            GPUDriverConfigResponse,
            Map<String, dynamic>
          >(gpuDriverConfig, (value) => value.toMap()),
      'machineType': machineType,
      'metadata': metadata,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccounts':
          pulumi.Input.mapInputValue<
            List<ServiceAccountResponse>,
            List<Map<String, dynamic>>
          >(
            serviceAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAccountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'shieldedInstanceConfig':
          pulumi.Input.mapInputValue<
            ShieldedInstanceConfigResponseNotebooksV2,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'tags': tags,
      'vmImage':
          pulumi.Input.mapInputValue<
            VmImageResponseNotebooksV2,
            Map<String, dynamic>
          >(vmImage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorConfigs: pulumi.decodeInput(
        map['acceleratorConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AcceleratorConfigResponseNotebooksV2.fromMap,
        ),
      ),
      bootDisk: pulumi.decodeObjectInput(
        map['bootDisk'],
        BootDiskResponse.fromMap,
      ),
      containerImage: pulumi.decodeObjectInput(
        map['containerImage'],
        ContainerImageResponseNotebooksV2.fromMap,
      ),
      dataDisks: pulumi.decodeInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, DataDiskResponse.fromMap),
      ),
      disablePublicIp: pulumi.decodeInput(
        map['disablePublicIp'],
        pulumi.decodeBool,
      ),
      enableIpForwarding: pulumi.decodeInput(
        map['enableIpForwarding'],
        pulumi.decodeBool,
      ),
      gpuDriverConfig: pulumi.decodeObjectInput(
        map['gpuDriverConfig'],
        GPUDriverConfigResponse.fromMap,
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      serviceAccounts: pulumi.decodeInput(
        map['serviceAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceAccountResponse.fromMap),
      ),
      shieldedInstanceConfig: pulumi.decodeObjectInput(
        map['shieldedInstanceConfig'],
        ShieldedInstanceConfigResponseNotebooksV2.fromMap,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vmImage: pulumi.decodeObjectInput(
        map['vmImage'],
        VmImageResponseNotebooksV2.fromMap,
      ),
    );
  }
}
