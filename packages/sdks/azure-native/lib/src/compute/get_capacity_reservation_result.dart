// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_reservation_instance_view_response.dart';
import 'sku_response.dart';
import 'sub_resource_read_only_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCapacityReservation.
class const GetCapacityReservationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The Capacity reservation instance view.
  final CapacityReservationInstanceViewResponse? instanceView,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Specifies the value of fault domain count that Capacity Reservation supports for requested VM size. **Note:** The fault domain count specified for a resource (like virtual machines scale set) must be less than or equal to this value if it deploys using capacity reservation. Minimum api-version: 2022-08-01.
  final int? platformFaultDomainCount,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// The date time when the capacity reservation was last updated.
  final String? provisioningTime,

  /// A unique id generated and assigned to the capacity reservation by the platform which does not change throughout the lifetime of the resource.
  final String? reservationId,

  /// SKU of the resource for which capacity needs be reserved. The SKU name and capacity is required to be set.  For Block capacity reservations, sku.capacity can only accept values 1, 2, 4, 8, 16, 32, 64. Currently VM Skus with the capability called 'CapacityReservationSupported' set to true are supported. When 'CapacityReservationSupported' is true, the SKU capability also specifies the 'SupportedCapacityReservationTypes', which lists the types of capacity reservations (such as Targeted or Block) that the SKU supports. Refer to List Microsoft.Compute SKUs in a region (https://docs.microsoft.com/rest/api/compute/resourceskus/list) for supported values.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Specifies the time at which the Capacity Reservation resource was created. Minimum api-version: 2021-11-01.
  final String? timeCreated,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// A list of all virtual machine resource ids that are associated with the capacity reservation.
  final List<SubResourceReadOnlyResponse>? virtualMachinesAssociated,

  /// The availability zones.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'instanceView': ?instanceView?.toMap(),
      'location': ?location,
      'name': ?name,
      'platformFaultDomainCount': ?platformFaultDomainCount,
      'provisioningState': ?provisioningState,
      'provisioningTime': ?provisioningTime,
      'reservationId': ?reservationId,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeCreated': ?timeCreated,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        CapacityReservationInstanceViewResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platformFaultDomainCount: pulumi.decodeOptional(
        map['platformFaultDomainCount'],
        pulumi.decodeInt,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      provisioningTime: pulumi.decodeOptional(
        map['provisioningTime'],
        pulumi.decodeString,
      ),
      reservationId: pulumi.decodeOptional(
        map['reservationId'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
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
