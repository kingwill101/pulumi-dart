// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_profile.dart';
import 'billing_profile.dart';
import 'capacity_reservation_profile.dart';
import 'diagnostics_profile.dart';
import 'scheduled_events_profile.dart';
import 'security_posture_reference.dart';
import 'security_profile.dart';
import 'service_artifact_reference.dart';
import 'virtual_machine_scale_set_extension_profile.dart';
import 'virtual_machine_scale_set_hardware_profile.dart';
import 'virtual_machine_scale_set_network_profile.dart';
import 'virtual_machine_scale_set_osprofile.dart';
import 'virtual_machine_scale_set_storage_profile.dart';

/// Describes a virtual machine scale set virtual machine profile.
class const VirtualMachineScaleSetVMProfile({
  /// Specifies the gallery applications that should be made available to the VM/VMSS
  final pulumi.Input<ApplicationProfile?>? applicationProfile,

  /// Specifies the billing related details of a Azure Spot VMSS. Minimum api-version: 2019-03-01.
  final pulumi.Input<BillingProfile?>? billingProfile,

  /// Specifies the capacity reservation related details of a scale set. Minimum api-version: 2021-04-01.
  final pulumi.Input<CapacityReservationProfile?>? capacityReservation,

  /// Specifies the boot diagnostic settings state. Minimum api-version: 2015-06-15.
  final pulumi.Input<DiagnosticsProfile?>? diagnosticsProfile,

  /// Specifies the eviction policy for the Azure Spot virtual machine and Azure Spot scale set. For Azure Spot virtual machines, both 'Deallocate' and 'Delete' are supported and the minimum api-version is 2019-03-01. For Azure Spot scale sets, both 'Deallocate' and 'Delete' are supported and the minimum api-version is 2017-10-30-preview.
  final pulumi.Input<dynamic>? evictionPolicy,

  /// Specifies a collection of settings for extensions installed on virtual machines in the scale set.
  final pulumi.Input<VirtualMachineScaleSetExtensionProfile?>? extensionProfile,

  /// Specifies the hardware profile related details of a scale set. Minimum api-version: 2021-11-01.
  final pulumi.Input<VirtualMachineScaleSetHardwareProfile?>? hardwareProfile,

  /// Specifies that the image or disk that is being used was licensed on-premises. &lt;br&gt;&lt;br&gt; Possible values for Windows Server operating system are: &lt;br&gt;&lt;br&gt; Windows_Client &lt;br&gt;&lt;br&gt; Windows_Server &lt;br&gt;&lt;br&gt; Possible values for Linux Server operating system are: &lt;br&gt;&lt;br&gt; RHEL_BYOS (for RHEL) &lt;br&gt;&lt;br&gt; SLES_BYOS (for SUSE) &lt;br&gt;&lt;br&gt; For more information, see [Azure Hybrid Use Benefit for Windows Server](https://docs.microsoft.com/azure/virtual-machines/windows/hybrid-use-benefit-licensing) &lt;br&gt;&lt;br&gt; [Azure Hybrid Use Benefit for Linux Server](https://docs.microsoft.com/azure/virtual-machines/linux/azure-hybrid-benefit-linux) &lt;br&gt;&lt;br&gt; Minimum api-version: 2015-06-15
  final pulumi.Input<String?>? licenseType,

  /// Specifies properties of the network interfaces of the virtual machines in the scale set.
  final pulumi.Input<VirtualMachineScaleSetNetworkProfile?>? networkProfile,

  /// Specifies the operating system settings for the virtual machines in the scale set.
  final pulumi.Input<VirtualMachineScaleSetOSProfile?>? osProfile,

  /// Specifies the priority for the virtual machines in the scale set. Minimum api-version: 2017-10-30-preview.
  final pulumi.Input<dynamic>? priority,

  /// Specifies Scheduled Event related configurations.
  final pulumi.Input<ScheduledEventsProfile?>? scheduledEventsProfile,

  /// Specifies the security posture to be used in the scale set. Minimum api-version: 2023-03-01
  final pulumi.Input<SecurityPostureReference?>? securityPostureReference,

  /// Specifies the Security related profile settings for the virtual machines in the scale set.
  final pulumi.Input<SecurityProfile?>? securityProfile,

  /// Specifies the service artifact reference id used to set same image version for all virtual machines in the scale set when using 'latest' image version. Minimum api-version: 2022-11-01
  final pulumi.Input<ServiceArtifactReference?>? serviceArtifactReference,

  /// Specifies the storage settings for the virtual machine disks.
  final pulumi.Input<VirtualMachineScaleSetStorageProfile?>? storageProfile,

  /// UserData for the virtual machines in the scale set, which must be base-64 encoded. Customer should not pass any secrets in here. Minimum api-version: 2021-03-01.
  final pulumi.Input<String?>? userData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationProfile,
            Map<String, dynamic>
          >(applicationProfile, (value) => value.toMap()),
      'billingProfile':
          ?pulumi.Input.mapOptionalInputValue<
            BillingProfile,
            Map<String, dynamic>
          >(billingProfile, (value) => value.toMap()),
      'capacityReservation':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityReservationProfile,
            Map<String, dynamic>
          >(capacityReservation, (value) => value.toMap()),
      'diagnosticsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticsProfile,
            Map<String, dynamic>
          >(diagnosticsProfile, (value) => value.toMap()),
      'evictionPolicy': ?evictionPolicy,
      'extensionProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetExtensionProfile,
            Map<String, dynamic>
          >(extensionProfile, (value) => value.toMap()),
      'hardwareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetHardwareProfile,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'licenseType': ?licenseType,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetOSProfile,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'priority': ?priority,
      'scheduledEventsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledEventsProfile,
            Map<String, dynamic>
          >(scheduledEventsProfile, (value) => value.toMap()),
      'securityPostureReference':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureReference,
            Map<String, dynamic>
          >(securityPostureReference, (value) => value.toMap()),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'serviceArtifactReference':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceArtifactReference,
            Map<String, dynamic>
          >(serviceArtifactReference, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetStorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'userData': ?userData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationProfile: pulumi.decodeOptionalObjectInput(
        map['applicationProfile'],
        ApplicationProfile.fromMap,
      ),
      billingProfile: pulumi.decodeOptionalObjectInput(
        map['billingProfile'],
        BillingProfile.fromMap,
      ),
      capacityReservation: pulumi.decodeOptionalObjectInput(
        map['capacityReservation'],
        CapacityReservationProfile.fromMap,
      ),
      diagnosticsProfile: pulumi.decodeOptionalObjectInput(
        map['diagnosticsProfile'],
        DiagnosticsProfile.fromMap,
      ),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        (value) => value,
      ),
      extensionProfile: pulumi.decodeOptionalObjectInput(
        map['extensionProfile'],
        VirtualMachineScaleSetExtensionProfile.fromMap,
      ),
      hardwareProfile: pulumi.decodeOptionalObjectInput(
        map['hardwareProfile'],
        VirtualMachineScaleSetHardwareProfile.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        VirtualMachineScaleSetNetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        VirtualMachineScaleSetOSProfile.fromMap,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], (value) => value),
      scheduledEventsProfile: pulumi.decodeOptionalObjectInput(
        map['scheduledEventsProfile'],
        ScheduledEventsProfile.fromMap,
      ),
      securityPostureReference: pulumi.decodeOptionalObjectInput(
        map['securityPostureReference'],
        SecurityPostureReference.fromMap,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SecurityProfile.fromMap,
      ),
      serviceArtifactReference: pulumi.decodeOptionalObjectInput(
        map['serviceArtifactReference'],
        ServiceArtifactReference.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        VirtualMachineScaleSetStorageProfile.fromMap,
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
    );
  }
}
