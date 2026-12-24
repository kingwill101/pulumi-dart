// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_capabilities.dart';
import 'application_profile.dart';
import 'billing_profile.dart';
import 'capacity_reservation_profile.dart';
import 'diagnostics_profile.dart';
import 'extended_location.dart';
import 'hardware_profile.dart';
import 'network_profile.dart';
import 'osprofile.dart';
import 'placement.dart';
import 'plan.dart';
import 'scheduled_events_policy.dart';
import 'scheduled_events_profile.dart';
import 'security_profile.dart';
import 'storage_profile.dart';
import 'sub_resource.dart';
import 'virtual_machine_identity.dart';

/// {@template pulumi_compute_virtual_machine_args_doc}
/// The set of arguments for VirtualMachine.
/// {@endtemplate}
/// {@macro pulumi_compute_virtual_machine_args_doc}
class const VirtualMachineArgs({
  /// Specifies additional capabilities enabled or disabled on the virtual machine.
  final pulumi.Input<AdditionalCapabilities?>? additionalCapabilities,

  /// Specifies the gallery applications that should be made available to the VM/VMSS.
  final pulumi.Input<ApplicationProfile?>? applicationProfile,

  /// Specifies information about the availability set that the virtual machine should be assigned to. Virtual machines specified in the same availability set are allocated to different nodes to maximize availability. For more information about availability sets, see [Availability sets overview](https://docs.microsoft.com/azure/virtual-machines/availability-set-overview). For more information on Azure planned maintenance, see [Maintenance and updates for Virtual Machines in Azure](https://docs.microsoft.com/azure/virtual-machines/maintenance-and-updates). Currently, a VM can only be added to availability set at creation time. The availability set to which the VM is being added should be under the same resource group as the availability set resource. An existing VM cannot be added to an availability set. This property cannot exist along with a non-null properties.virtualMachineScaleSet reference.
  final pulumi.Input<SubResource?>? availabilitySet,

  /// Specifies the billing related details of a Azure Spot virtual machine. Minimum api-version: 2019-03-01.
  final pulumi.Input<BillingProfile?>? billingProfile,

  /// Specifies information about the capacity reservation that is used to allocate virtual machine. Minimum api-version: 2021-04-01.
  final pulumi.Input<CapacityReservationProfile?>? capacityReservation,

  /// Specifies the boot diagnostic settings state. Minimum api-version: 2015-06-15.
  final pulumi.Input<DiagnosticsProfile?>? diagnosticsProfile,

  /// Specifies the eviction policy for the Azure Spot virtual machine and Azure Spot scale set. For Azure Spot virtual machines, both 'Deallocate' and 'Delete' are supported and the minimum api-version is 2019-03-01. For Azure Spot scale sets, both 'Deallocate' and 'Delete' are supported and the minimum api-version is 2017-10-30-preview.
  final pulumi.Input<dynamic>? evictionPolicy,

  /// The extended location of the Virtual Machine.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Specifies the time alloted for all extensions to start. The time duration should be between 15 minutes and 120 minutes (inclusive) and should be specified in ISO 8601 format. The default value is 90 minutes (PT1H30M). Minimum api-version: 2020-06-01.
  final pulumi.Input<String?>? extensionsTimeBudget,

  /// Specifies the hardware settings for the virtual machine.
  final pulumi.Input<HardwareProfile?>? hardwareProfile,

  /// Specifies information about the dedicated host that the virtual machine resides in. Minimum api-version: 2018-10-01.
  final pulumi.Input<SubResource?>? host,

  /// Specifies information about the dedicated host group that the virtual machine resides in. **Note:** User cannot specify both host and hostGroup properties. Minimum api-version: 2020-06-01.
  final pulumi.Input<SubResource?>? hostGroup,

  /// The identity of the virtual machine, if configured.
  final pulumi.Input<VirtualMachineIdentity?>? identity,

  /// Specifies that the image or disk that is being used was licensed on-premises. &lt;br&gt;&lt;br&gt; Possible values for Windows Server operating system are: &lt;br&gt;&lt;br&gt; Windows_Client &lt;br&gt;&lt;br&gt; Windows_Server &lt;br&gt;&lt;br&gt; Possible values for Linux Server operating system are: &lt;br&gt;&lt;br&gt; RHEL_BYOS (for RHEL) &lt;br&gt;&lt;br&gt; SLES_BYOS (for SUSE) &lt;br&gt;&lt;br&gt; For more information, see [Azure Hybrid Use Benefit for Windows Server](https://docs.microsoft.com/azure/virtual-machines/windows/hybrid-use-benefit-licensing) &lt;br&gt;&lt;br&gt; [Azure Hybrid Use Benefit for Linux Server](https://docs.microsoft.com/azure/virtual-machines/linux/azure-hybrid-benefit-linux) &lt;br&gt;&lt;br&gt; Minimum api-version: 2015-06-15
  final pulumi.Input<String?>? licenseType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Specifies the network interfaces of the virtual machine.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// Specifies the operating system settings used while creating the virtual machine. Some of the settings cannot be changed once VM is provisioned.
  final pulumi.Input<OSProfile?>? osProfile,

  /// Placement section specifies the user-defined constraints for virtual machine hardware placement. This property cannot be changed once VM is provisioned. Minimum api-version: 2024-11-01.
  final pulumi.Input<Placement?>? placement,

  /// Specifies information about the marketplace image used to create the virtual machine. This element is only used for marketplace images. Before you can use a marketplace image from an API, you must enable the image for programmatic use.  In the Azure portal, find the marketplace image that you want to use and then click **Want to deploy programmatically, Get Started -&gt;**. Enter any required information and then click **Save**.
  final pulumi.Input<Plan?>? plan,

  /// Specifies the scale set logical fault domain into which the Virtual Machine will be created. By default, the Virtual Machine will by automatically assigned to a fault domain that best maintains balance across available fault domains. This is applicable only if the 'virtualMachineScaleSet' property of this Virtual Machine is set. The Virtual Machine Scale Set that is referenced, must have 'platformFaultDomainCount' greater than 1. This property cannot be updated once the Virtual Machine is created. Fault domain assignment can be viewed in the Virtual Machine Instance View. Minimum api‐version: 2020‐12‐01.
  final pulumi.Input<int?>? platformFaultDomain,

  /// Specifies the priority for the virtual machine. Minimum api-version: 2019-03-01
  final pulumi.Input<dynamic>? priority,

  /// Specifies information about the proximity placement group that the virtual machine should be assigned to. Minimum api-version: 2018-04-01.
  final pulumi.Input<SubResource?>? proximityPlacementGroup,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies Redeploy, Reboot and ScheduledEventsAdditionalPublishingTargets Scheduled Event related configurations for the virtual machine.
  final pulumi.Input<ScheduledEventsPolicy?>? scheduledEventsPolicy,

  /// Specifies Scheduled Event related configurations.
  final pulumi.Input<ScheduledEventsProfile?>? scheduledEventsProfile,

  /// Specifies the Security related profile settings for the virtual machine.
  final pulumi.Input<SecurityProfile?>? securityProfile,

  /// Specifies the storage settings for the virtual machine disks.
  final pulumi.Input<StorageProfile?>? storageProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// UserData for the VM, which must be base-64 encoded. Customer should not pass any secrets in here. Minimum api-version: 2021-03-01.
  final pulumi.Input<String?>? userData,

  /// Specifies information about the virtual machine scale set that the virtual machine should be assigned to. Virtual machines specified in the same virtual machine scale set are allocated to different nodes to maximize availability. Currently, a VM can only be added to virtual machine scale set at creation time. An existing VM cannot be added to a virtual machine scale set. This property cannot exist along with a non-null properties.availabilitySet reference. Minimum api‐version: 2019‐03‐01.
  final pulumi.Input<SubResource?>? virtualMachineScaleSet,

  /// The name of the virtual machine.
  final pulumi.Input<String?>? vmName,

  /// The availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            AdditionalCapabilities,
            Map<String, dynamic>
          >(additionalCapabilities, (value) => value.toMap()),
      'applicationProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationProfile,
            Map<String, dynamic>
          >(applicationProfile, (value) => value.toMap()),
      'availabilitySet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(availabilitySet, (value) => value.toMap()),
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
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'extensionsTimeBudget': ?extensionsTimeBudget,
      'hardwareProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HardwareProfile,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'host':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'hostGroup':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(hostGroup, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'licenseType': ?licenseType,
      'location': ?location,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          ?pulumi.Input.mapOptionalInputValue<OSProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'placement':
          ?pulumi.Input.mapOptionalInputValue<Placement, Map<String, dynamic>>(
            placement,
            (value) => value.toMap(),
          ),
      'plan': ?pulumi.Input.mapOptionalInputValue<Plan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'platformFaultDomain': ?platformFaultDomain,
      'priority': ?priority,
      'proximityPlacementGroup':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(proximityPlacementGroup, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'scheduledEventsPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledEventsPolicy,
            Map<String, dynamic>
          >(scheduledEventsPolicy, (value) => value.toMap()),
      'scheduledEventsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledEventsProfile,
            Map<String, dynamic>
          >(scheduledEventsProfile, (value) => value.toMap()),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'tags': ?tags,
      'userData': ?userData,
      'virtualMachineScaleSet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualMachineScaleSet, (value) => value.toMap()),
      'vmName': ?vmName,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeOptionalObjectInput(
        map['additionalCapabilities'],
        AdditionalCapabilities.fromMap,
      ),
      applicationProfile: pulumi.decodeOptionalObjectInput(
        map['applicationProfile'],
        ApplicationProfile.fromMap,
      ),
      availabilitySet: pulumi.decodeOptionalObjectInput(
        map['availabilitySet'],
        SubResource.fromMap,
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
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      extensionsTimeBudget: pulumi.decodeOptionalInput(
        map['extensionsTimeBudget'],
        pulumi.decodeString,
      ),
      hardwareProfile: pulumi.decodeOptionalObjectInput(
        map['hardwareProfile'],
        HardwareProfile.fromMap,
      ),
      host: pulumi.decodeOptionalObjectInput(map['host'], SubResource.fromMap),
      hostGroup: pulumi.decodeOptionalObjectInput(
        map['hostGroup'],
        SubResource.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        VirtualMachineIdentity.fromMap,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      osProfile: pulumi.decodeOptionalObjectInput(
        map['osProfile'],
        OSProfile.fromMap,
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        Placement.fromMap,
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], Plan.fromMap),
      platformFaultDomain: pulumi.decodeOptionalInput(
        map['platformFaultDomain'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], (value) => value),
      proximityPlacementGroup: pulumi.decodeOptionalObjectInput(
        map['proximityPlacementGroup'],
        SubResource.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduledEventsPolicy: pulumi.decodeOptionalObjectInput(
        map['scheduledEventsPolicy'],
        ScheduledEventsPolicy.fromMap,
      ),
      scheduledEventsProfile: pulumi.decodeOptionalObjectInput(
        map['scheduledEventsProfile'],
        ScheduledEventsProfile.fromMap,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SecurityProfile.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      virtualMachineScaleSet: pulumi.decodeOptionalObjectInput(
        map['virtualMachineScaleSet'],
        SubResource.fromMap,
      ),
      vmName: pulumi.decodeOptionalInput(map['vmName'], pulumi.decodeString),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
