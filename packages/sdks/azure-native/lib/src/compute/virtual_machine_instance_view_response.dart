// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'boot_diagnostics_instance_view_response.dart';
import 'disk_instance_view_response.dart';
import 'instance_view_status_response.dart';
import 'maintenance_redeploy_status_response.dart';
import 'virtual_machine_agent_instance_view_response.dart';
import 'virtual_machine_extension_instance_view_response.dart';
import 'virtual_machine_health_status_response.dart';
import 'virtual_machine_patch_status_response.dart';

/// The instance view of a virtual machine.
class const VirtualMachineInstanceViewResponse({
  /// Resource id of the dedicated host, on which the virtual machine is allocated through automatic placement, when the virtual machine is associated with a dedicated host group that has automatic placement enabled. Minimum api-version: 2020-06-01.
  required final pulumi.Input<String> assignedHost,

  /// Boot Diagnostics is a debugging feature which allows you to view Console Output and Screenshot to diagnose VM status. You can easily view the output of your console log. Azure also enables you to see a screenshot of the VM from the hypervisor.
  final pulumi.Input<BootDiagnosticsInstanceViewResponse?>? bootDiagnostics,

  /// The computer name assigned to the virtual machine.
  final pulumi.Input<String?>? computerName,

  /// The virtual machine disk information.
  final pulumi.Input<List<DiskInstanceViewResponse>?>? disks,

  /// The extensions information.
  final pulumi.Input<List<VirtualMachineExtensionInstanceViewResponse>?>?
  extensions,

  /// Specifies the HyperVGeneration Type associated with a resource
  final pulumi.Input<String?>? hyperVGeneration,

  /// [Preview Feature] Specifies whether the VM is currently in or out of the Standby Pool.
  required final pulumi.Input<bool> isVMInStandbyPool,

  /// The Maintenance Operation status on the virtual machine.
  final pulumi.Input<MaintenanceRedeployStatusResponse?>?
  maintenanceRedeployStatus,

  /// The Operating System running on the virtual machine.
  final pulumi.Input<String?>? osName,

  /// The version of Operating System running on the virtual machine.
  final pulumi.Input<String?>? osVersion,

  /// [Preview Feature] The status of virtual machine patch operations.
  final pulumi.Input<VirtualMachinePatchStatusResponse?>? patchStatus,

  /// Specifies the fault domain of the virtual machine.
  final pulumi.Input<int?>? platformFaultDomain,

  /// Specifies the update domain of the virtual machine.
  final pulumi.Input<int?>? platformUpdateDomain,

  /// The Remote desktop certificate thumbprint.
  final pulumi.Input<String?>? rdpThumbPrint,

  /// The resource status information.
  final pulumi.Input<List<InstanceViewStatusResponse>?>? statuses,

  /// The VM Agent running on the virtual machine.
  final pulumi.Input<VirtualMachineAgentInstanceViewResponse?>? vmAgent,

  /// The health status for the VM.
  required final pulumi.Input<VirtualMachineHealthStatusResponse> vmHealth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedHost': assignedHost,
      'bootDiagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            BootDiagnosticsInstanceViewResponse,
            Map<String, dynamic>
          >(bootDiagnostics, (value) => value.toMap()),
      'computerName': ?computerName,
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiskInstanceViewResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  DiskInstanceViewResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineExtensionInstanceViewResponse>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineExtensionInstanceViewResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hyperVGeneration': ?hyperVGeneration,
      'isVMInStandbyPool': isVMInStandbyPool,
      'maintenanceRedeployStatus':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceRedeployStatusResponse,
            Map<String, dynamic>
          >(maintenanceRedeployStatus, (value) => value.toMap()),
      'osName': ?osName,
      'osVersion': ?osVersion,
      'patchStatus':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePatchStatusResponse,
            Map<String, dynamic>
          >(patchStatus, (value) => value.toMap()),
      'platformFaultDomain': ?platformFaultDomain,
      'platformUpdateDomain': ?platformUpdateDomain,
      'rdpThumbPrint': ?rdpThumbPrint,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceViewStatusResponse>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceViewStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmAgent':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineAgentInstanceViewResponse,
            Map<String, dynamic>
          >(vmAgent, (value) => value.toMap()),
      'vmHealth':
          pulumi.Input.mapInputValue<
            VirtualMachineHealthStatusResponse,
            Map<String, dynamic>
          >(vmHealth, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedHost: pulumi.decodeInput(
        map['assignedHost'],
        pulumi.decodeString,
      ),
      bootDiagnostics: pulumi.decodeOptionalObjectInput(
        map['bootDiagnostics'],
        BootDiagnosticsInstanceViewResponse.fromMap,
      ),
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) =>
            pulumi.decodeObjectList(value, DiskInstanceViewResponse.fromMap),
      ),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineExtensionInstanceViewResponse.fromMap,
        ),
      ),
      hyperVGeneration: pulumi.decodeOptionalInput(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      isVMInStandbyPool: pulumi.decodeInput(
        map['isVMInStandbyPool'],
        pulumi.decodeBool,
      ),
      maintenanceRedeployStatus: pulumi.decodeOptionalObjectInput(
        map['maintenanceRedeployStatus'],
        MaintenanceRedeployStatusResponse.fromMap,
      ),
      osName: pulumi.decodeOptionalInput(map['osName'], pulumi.decodeString),
      osVersion: pulumi.decodeOptionalInput(
        map['osVersion'],
        pulumi.decodeString,
      ),
      patchStatus: pulumi.decodeOptionalObjectInput(
        map['patchStatus'],
        VirtualMachinePatchStatusResponse.fromMap,
      ),
      platformFaultDomain: pulumi.decodeOptionalInput(
        map['platformFaultDomain'],
        pulumi.decodeInt,
      ),
      platformUpdateDomain: pulumi.decodeOptionalInput(
        map['platformUpdateDomain'],
        pulumi.decodeInt,
      ),
      rdpThumbPrint: pulumi.decodeOptionalInput(
        map['rdpThumbPrint'],
        pulumi.decodeString,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
      vmAgent: pulumi.decodeOptionalObjectInput(
        map['vmAgent'],
        VirtualMachineAgentInstanceViewResponse.fromMap,
      ),
      vmHealth: pulumi.decodeObjectInput(
        map['vmHealth'],
        VirtualMachineHealthStatusResponse.fromMap,
      ),
    );
  }
}
