// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_view_status_response.dart';
import 'scheduled_events_policy_response.dart';
import 'sku_response.dart';
import 'sub_resource_response.dart';
import 'system_data_response.dart';
import 'virtual_machine_scale_set_migration_info_response.dart';

/// Result data returned by getAvailabilitySet.
class const GetAvailabilitySetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Fault Domain count.
  final int? platformFaultDomainCount,

  /// Update Domain count.
  final int? platformUpdateDomainCount,

  /// Specifies information about the proximity placement group that the availability set should be assigned to. Minimum api-version: 2018-04-01.
  final SubResourceResponse? proximityPlacementGroup,

  /// Specifies Redeploy, Reboot and ScheduledEventsAdditionalPublishingTargets Scheduled Event related configurations for the availability set.
  final ScheduledEventsPolicyResponse? scheduledEventsPolicy,

  /// Sku of the availability set, only name is required to be set. See AvailabilitySetSkuTypes for possible set of values. Use 'Aligned' for virtual machines with managed disks and 'Classic' for virtual machines with unmanaged disks. Default value is 'Classic'.
  final SkuResponse? sku,

  /// The resource status information.
  final List<InstanceViewStatusResponse>? statuses,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Describes the migration properties on the Availability Set.
  final VirtualMachineScaleSetMigrationInfoResponse?
  virtualMachineScaleSetMigrationInfo,

  /// A list of references to all virtual machines in the availability set.
  final List<SubResourceResponse>? virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'platformFaultDomainCount': ?platformFaultDomainCount,
      'platformUpdateDomainCount': ?platformUpdateDomainCount,
      'proximityPlacementGroup': ?proximityPlacementGroup?.toMap(),
      'scheduledEventsPolicy': ?scheduledEventsPolicy?.toMap(),
      'sku': ?sku?.toMap(),
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InstanceViewStatusResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualMachineScaleSetMigrationInfo':
          ?virtualMachineScaleSetMigrationInfo?.toMap(),
      'virtualMachines': ?switch (virtualMachines) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platformFaultDomainCount: pulumi.decodeOptional(
        map['platformFaultDomainCount'],
        pulumi.decodeInt,
      ),
      platformUpdateDomainCount: pulumi.decodeOptional(
        map['platformUpdateDomainCount'],
        pulumi.decodeInt,
      ),
      proximityPlacementGroup: pulumi.decodeNullableObject(
        map['proximityPlacementGroup'],
        SubResourceResponse.fromMap,
      ),
      scheduledEventsPolicy: pulumi.decodeNullableObject(
        map['scheduledEventsPolicy'],
        ScheduledEventsPolicyResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualMachineScaleSetMigrationInfo: pulumi.decodeNullableObject(
        map['virtualMachineScaleSetMigrationInfo'],
        VirtualMachineScaleSetMigrationInfoResponse.fromMap,
      ),
      virtualMachines: pulumi.decodeOptional(
        map['virtualMachines'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
    );
  }
}
