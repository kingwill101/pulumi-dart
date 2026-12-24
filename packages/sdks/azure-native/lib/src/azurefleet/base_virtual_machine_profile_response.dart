// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_profile_response.dart';
import 'capacity_reservation_profile_response.dart';
import 'diagnostics_profile_response.dart';
import 'scheduled_events_profile_response.dart';
import 'security_posture_reference_response.dart';
import 'security_profile_response.dart';
import 'service_artifact_reference_response.dart';
import 'virtual_machine_scale_set_extension_profile_response.dart';
import 'virtual_machine_scale_set_hardware_profile_response.dart';
import 'virtual_machine_scale_set_network_profile_response.dart';
import 'virtual_machine_scale_set_osprofile_response.dart';
import 'virtual_machine_scale_set_storage_profile_response.dart';

/// Describes the base virtual machine profile for fleet
class const BaseVirtualMachineProfileResponse({
  /// Specifies the gallery applications that should be made available to the VM/VMSS
  final pulumi.Input<ApplicationProfileResponse?>? applicationProfile,

  /// Specifies the capacity reservation related details of a scale set. Minimum
  /// api-version: 2021-04-01.
  final pulumi.Input<CapacityReservationProfileResponse?>? capacityReservation,

  /// Specifies the boot diagnostic settings state.
  final pulumi.Input<DiagnosticsProfileResponse?>? diagnosticsProfile,

  /// Specifies a collection of settings for extensions installed on virtual machines
  /// in the scale set.
  final pulumi.Input<VirtualMachineScaleSetExtensionProfileResponse?>?
  extensionProfile,

  /// Specifies the hardware profile related details of a scale set. Minimum
  /// api-version: 2021-11-01.
  final pulumi.Input<VirtualMachineScaleSetHardwareProfileResponse?>?
  hardwareProfile,

  /// Specifies that the image or disk that is being used was licensed on-premises.
  /// &lt;br&gt;&lt;br&gt; Possible values for Windows Server operating system are: &lt;br&gt;&lt;br&gt;
  /// Windows_Client &lt;br&gt;&lt;br&gt; Windows_Server &lt;br&gt;&lt;br&gt; Possible values for Linux
  /// Server operating system are: &lt;br&gt;&lt;br&gt; RHEL_BYOS (for RHEL) &lt;br&gt;&lt;br&gt; SLES_BYOS
  /// (for SUSE) &lt;br&gt;&lt;br&gt; For more information, see [Azure Hybrid Use Benefit for
  /// Windows
  /// Server](https://learn.microsoft.com/azure/virtual-machines/windows/hybrid-use-benefit-licensing)
  /// &lt;br&gt;&lt;br&gt; [Azure Hybrid Use Benefit for Linux
  /// Server](https://learn.microsoft.com/azure/virtual-machines/linux/azure-hybrid-benefit-linux)
  /// &lt;br&gt;&lt;br&gt; Minimum api-version: 2015-06-15
  final pulumi.Input<String?>? licenseType,

  /// Specifies properties of the network interfaces of the virtual machines in the
  /// scale set.
  final pulumi.Input<VirtualMachineScaleSetNetworkProfileResponse?>?
  networkProfile,

  /// Specifies the operating system settings for the virtual machines in the scale
  /// set.
  final pulumi.Input<VirtualMachineScaleSetOSProfileResponse?>? osProfile,

  /// Specifies Scheduled Event related configurations.
  final pulumi.Input<ScheduledEventsProfileResponse?>? scheduledEventsProfile,

  /// Specifies the security posture to be used for all virtual machines in the scale
  /// set. Minimum api-version: 2023-03-01
  final pulumi.Input<SecurityPostureReferenceResponse?>?
  securityPostureReference,

  /// Specifies the Security related profile settings for the virtual machines in the
  /// scale set.
  final pulumi.Input<SecurityProfileResponse?>? securityProfile,

  /// Specifies the service artifact reference id used to set same image version for
  /// all virtual machines in the scale set when using 'latest' image version.
  /// Minimum api-version: 2022-11-01
  final pulumi.Input<ServiceArtifactReferenceResponse?>?
  serviceArtifactReference,

  /// Specifies the storage settings for the virtual machine disks.
  final pulumi.Input<VirtualMachineScaleSetStorageProfileResponse?>?
  storageProfile,

  /// Specifies the time in which this VM profile for the Virtual Machine Scale Set
  /// was created. Minimum API version for this property is 2023-09-01. This value
  /// will be added to VMSS Flex VM tags when creating/updating the VMSS VM Profile
  /// with minimum api-version 2023-09-01. Examples: "2024-07-01T00:00:01.1234567+00:00"
  required final pulumi.Input<String> timeCreated,

  /// UserData for the virtual machines in the scale set, which must be base-64
  /// encoded. Customer should not pass any secrets in here. Minimum api-version:
  /// 2021-03-01.
  final pulumi.Input<String?>? userData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationProfileResponse,
            Map<String, dynamic>
          >(applicationProfile, (value) => value.toMap()),
      'capacityReservation':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityReservationProfileResponse,
            Map<String, dynamic>
          >(capacityReservation, (value) => value.toMap()),
      'diagnosticsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticsProfileResponse,
            Map<String, dynamic>
          >(diagnosticsProfile, (value) => value.toMap()),
      'extensionProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetExtensionProfileResponse,
            Map<String, dynamic>
          >(extensionProfile, (value) => value.toMap()),
      'hardwareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetHardwareProfileResponse,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'licenseType': ?licenseType,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetNetworkProfileResponse,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetOSProfileResponse,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'scheduledEventsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledEventsProfileResponse,
            Map<String, dynamic>
          >(scheduledEventsProfile, (value) => value.toMap()),
      'securityPostureReference':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureReferenceResponse,
            Map<String, dynamic>
          >(securityPostureReference, (value) => value.toMap()),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileResponse,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'serviceArtifactReference':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceArtifactReferenceResponse,
            Map<String, dynamic>
          >(serviceArtifactReference, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetStorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'timeCreated': timeCreated,
      'userData': ?userData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationProfile: pulumi.decodeOptionalObjectInput(
        map['applicationProfile'],
        ApplicationProfileResponse.fromMap,
      ),
      capacityReservation: pulumi.decodeOptionalObjectInput(
        map['capacityReservation'],
        CapacityReservationProfileResponse.fromMap,
      ),
      diagnosticsProfile: pulumi.decodeOptionalObjectInput(
        map['diagnosticsProfile'],
        DiagnosticsProfileResponse.fromMap,
      ),
      extensionProfile: pulumi.decodeOptionalObjectInput(
        map['extensionProfile'],
        VirtualMachineScaleSetExtensionProfileResponse.fromMap,
      ),
      hardwareProfile: pulumi.decodeOptionalObjectInput(
        map['hardwareProfile'],
        VirtualMachineScaleSetHardwareProfileResponse.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        VirtualMachineScaleSetNetworkProfileResponse.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        VirtualMachineScaleSetOSProfileResponse.fromMap,
      ),
      scheduledEventsProfile: pulumi.decodeOptionalObjectInput(
        map['scheduledEventsProfile'],
        ScheduledEventsProfileResponse.fromMap,
      ),
      securityPostureReference: pulumi.decodeOptionalObjectInput(
        map['securityPostureReference'],
        SecurityPostureReferenceResponse.fromMap,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SecurityProfileResponse.fromMap,
      ),
      serviceArtifactReference: pulumi.decodeOptionalObjectInput(
        map['serviceArtifactReference'],
        ServiceArtifactReferenceResponse.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        VirtualMachineScaleSetStorageProfileResponse.fromMap,
      ),
      timeCreated: pulumi.decodeInput(map['timeCreated'], pulumi.decodeString),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
    );
  }
}
