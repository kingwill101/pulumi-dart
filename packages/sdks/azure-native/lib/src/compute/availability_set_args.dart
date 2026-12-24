// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_events_policy.dart';
import 'sku.dart';
import 'sub_resource.dart';

/// {@template pulumi_compute_availability_set_args_doc}
/// The set of arguments for AvailabilitySet.
/// {@endtemplate}
/// {@macro pulumi_compute_availability_set_args_doc}
class const AvailabilitySetArgs({
  /// The name of the availability set.
  final pulumi.Input<String?>? availabilitySetName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Fault Domain count.
  final pulumi.Input<int?>? platformFaultDomainCount,

  /// Update Domain count.
  final pulumi.Input<int?>? platformUpdateDomainCount,

  /// Specifies information about the proximity placement group that the availability set should be assigned to. Minimum api-version: 2018-04-01.
  final pulumi.Input<SubResource?>? proximityPlacementGroup,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies Redeploy, Reboot and ScheduledEventsAdditionalPublishingTargets Scheduled Event related configurations for the availability set.
  final pulumi.Input<ScheduledEventsPolicy?>? scheduledEventsPolicy,

  /// Sku of the availability set, only name is required to be set. See AvailabilitySetSkuTypes for possible set of values. Use 'Aligned' for virtual machines with managed disks and 'Classic' for virtual machines with unmanaged disks. Default value is 'Classic'.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of references to all virtual machines in the availability set.
  final pulumi.Input<List<SubResource>?>? virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySetName': ?availabilitySetName,
      'location': ?location,
      'platformFaultDomainCount': ?platformFaultDomainCount,
      'platformUpdateDomainCount': ?platformUpdateDomainCount,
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
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'virtualMachines':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            virtualMachines,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySetName: pulumi.decodeOptionalInput(
        map['availabilitySetName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      platformFaultDomainCount: pulumi.decodeOptionalInput(
        map['platformFaultDomainCount'],
        pulumi.decodeInt,
      ),
      platformUpdateDomainCount: pulumi.decodeOptionalInput(
        map['platformUpdateDomainCount'],
        pulumi.decodeInt,
      ),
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
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachines: pulumi.decodeOptionalInput(
        map['virtualMachines'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
    );
  }
}
