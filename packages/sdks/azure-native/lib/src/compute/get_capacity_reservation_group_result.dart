// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_reservation_group_instance_view_response.dart';
import 'resource_sharing_profile_response.dart';
import 'sub_resource_read_only_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCapacityReservationGroup.
class const GetCapacityReservationGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A list of all capacity reservation resource ids that belong to capacity reservation group.
  final List<SubResourceReadOnlyResponse>? capacityReservations,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The capacity reservation group instance view which has the list of instance views for all the capacity reservations that belong to the capacity reservation group.
  final CapacityReservationGroupInstanceViewResponse? instanceView,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Specifies the settings to enable sharing across subscriptions for the capacity reservation group resource. The capacity reservation group resource can generally be shared across subscriptions belonging to a single Azure AAD tenant or across AAD tenants if there is a trust relationship established between the tenants.  Block capacity reservation does not support sharing across subscriptions. **Note:** Minimum api-version: 2023-09-01. Please refer to https://aka.ms/computereservationsharing for more details.
  final ResourceSharingProfileResponse? sharingProfile,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// A list of references to all virtual machines associated to the capacity reservation group.
  final List<SubResourceReadOnlyResponse>? virtualMachinesAssociated,

  /// The availability zones.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'capacityReservations': ?switch (capacityReservations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SubResourceReadOnlyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceView': ?instanceView?.toMap(),
      'location': ?location,
      'name': ?name,
      'sharingProfile': ?sharingProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualMachinesAssociated': ?switch (virtualMachinesAssociated) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SubResourceReadOnlyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      capacityReservations: pulumi.decodeOptional(
        map['capacityReservations'],
        (value) =>
            pulumi.decodeObjectList(value, SubResourceReadOnlyResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        CapacityReservationGroupInstanceViewResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sharingProfile: pulumi.decodeNullableObject(
        map['sharingProfile'],
        ResourceSharingProfileResponse.fromMap,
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
      virtualMachinesAssociated: pulumi.decodeOptional(
        map['virtualMachinesAssociated'],
        (value) =>
            pulumi.decodeObjectList(value, SubResourceReadOnlyResponse.fromMap),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
