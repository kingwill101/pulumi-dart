// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_capabilities_response.dart';
import 'application_profile_response.dart';
import 'capacity_reservation_profile_response.dart';
import 'diagnostics_profile_response.dart';
import 'network_profile_response.dart';
import 'osprofile_response.dart';
import 'scheduled_events_policy_response.dart';
import 'scheduled_events_profile_response.dart';
import 'security_profile_response.dart';
import 'storage_profile_response.dart';

/// Describes the properties of a Virtual Machine.
class const VirtualMachineProfileResponse({
  /// Specifies additional capabilities enabled or disabled on the virtual machine.
  final pulumi.Input<AdditionalCapabilitiesResponse?>? additionalCapabilities,

  /// Specifies the gallery applications that should be made available to the VM.
  final pulumi.Input<ApplicationProfileResponse?>? applicationProfile,

  /// Specifies information about the capacity reservation that is used to allocate virtual machine. Minimum compute api-version: 2021-04-01.
  final pulumi.Input<CapacityReservationProfileResponse?>? capacityReservation,

  /// Specifies the boot diagnostic settings state. Minimum compute api-version: 2015-06-15.
  final pulumi.Input<DiagnosticsProfileResponse?>? diagnosticsProfile,

  /// Specifies the time alloted for all extensions to start. The time duration should be between 15 minutes and 120 minutes (inclusive) and should be specified in ISO 8601 format. The default value is 90 minutes (PT1H30M). Minimum compute api-version: 2020-06-01.
  final pulumi.Input<String?>? extensionsTimeBudget,

  /// Specifies that the image or disk that is being used was licensed on-premises. &lt;br&gt;&lt;br&gt; Possible values for Windows Server operating system are: &lt;br&gt;&lt;br&gt; Windows_Client &lt;br&gt;&lt;br&gt; Windows_Server &lt;br&gt;&lt;br&gt; Possible values for Linux Server operating system are: &lt;br&gt;&lt;br&gt; RHEL_BYOS (for RHEL) &lt;br&gt;&lt;br&gt; SLES_BYOS (for SUSE) &lt;br&gt;&lt;br&gt; For more information, see [Azure Hybrid Use Benefit for Windows Server](https://docs.microsoft.com/azure/virtual-machines/windows/hybrid-use-benefit-licensing) &lt;br&gt;&lt;br&gt; [Azure Hybrid Use Benefit for Linux Server](https://docs.microsoft.com/azure/virtual-machines/linux/azure-hybrid-benefit-linux) &lt;br&gt;&lt;br&gt; Minimum api-version: 2015-06-15
  final pulumi.Input<String?>? licenseType,

  /// Specifies the network interfaces of the virtual machine.
  final pulumi.Input<NetworkProfileResponse?>? networkProfile,

  /// Specifies the operating system settings used while creating the virtual machine. Some of the settings cannot be changed once VM is provisioned.
  final pulumi.Input<OSProfileResponse?>? osProfile,

  /// Specifies Redeploy, Reboot and ScheduledEventsAdditionalPublishingTargets Scheduled Event related configurations for the virtual machine.
  final pulumi.Input<ScheduledEventsPolicyResponse?>? scheduledEventsPolicy,

  /// Specifies Scheduled Event related configurations.
  final pulumi.Input<ScheduledEventsProfileResponse?>? scheduledEventsProfile,

  /// Specifies the Security related profile settings for the virtual machine.
  final pulumi.Input<SecurityProfileResponse?>? securityProfile,

  /// Specifies the storage settings for the virtual machine disks.
  final pulumi.Input<StorageProfileResponse?>? storageProfile,

  /// UserData for the VM, which must be base-64 encoded. Customer should not pass any secrets in here. Minimum compute api-version: 2021-03-01.
  final pulumi.Input<String?>? userData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalCapabilitiesResponse,
            Map<String, dynamic>
          >(additionalCapabilities, (value) => value.toMap()),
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
      'extensionsTimeBudget': ?extensionsTimeBudget,
      'licenseType': ?licenseType,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfileResponse,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<
            OSProfileResponse,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'scheduledEventsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledEventsPolicyResponse,
            Map<String, dynamic>
          >(scheduledEventsPolicy, (value) => value.toMap()),
      'scheduledEventsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledEventsProfileResponse,
            Map<String, dynamic>
          >(scheduledEventsProfile, (value) => value.toMap()),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfileResponse,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'userData': ?userData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeOptionalObjectInput(
        map['additionalCapabilities'],
        AdditionalCapabilitiesResponse.fromMap,
      ),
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
      extensionsTimeBudget: pulumi.decodeOptionalInput(
        map['extensionsTimeBudget'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OSProfileResponse.fromMap,
      ),
      scheduledEventsPolicy: pulumi.decodeOptionalObjectInput(
        map['scheduledEventsPolicy'],
        ScheduledEventsPolicyResponse.fromMap,
      ),
      scheduledEventsProfile: pulumi.decodeOptionalObjectInput(
        map['scheduledEventsProfile'],
        ScheduledEventsProfileResponse.fromMap,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SecurityProfileResponse.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
    );
  }
}
