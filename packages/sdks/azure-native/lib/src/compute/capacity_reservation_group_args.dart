// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_sharing_profile.dart';

/// {@template pulumi_compute_capacity_reservation_group_args_doc}
/// The set of arguments for CapacityReservationGroup.
/// {@endtemplate}
/// {@macro pulumi_compute_capacity_reservation_group_args_doc}
class const CapacityReservationGroupArgs({
  /// The name of the capacity reservation group.
  final pulumi.Input<String?>? capacityReservationGroupName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the settings to enable sharing across subscriptions for the capacity reservation group resource. The capacity reservation group resource can generally be shared across subscriptions belonging to a single Azure AAD tenant or across AAD tenants if there is a trust relationship established between the tenants.  Block capacity reservation does not support sharing across subscriptions. **Note:** Minimum api-version: 2023-09-01. Please refer to https://aka.ms/computereservationsharing for more details.
  final pulumi.Input<ResourceSharingProfile?>? sharingProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityReservationGroupName': ?capacityReservationGroupName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sharingProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSharingProfile,
            Map<String, dynamic>
          >(sharingProfile, (value) => value.toMap()),
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityReservationGroupName: pulumi.decodeOptionalInput(
        map['capacityReservationGroupName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sharingProfile: pulumi.decodeOptionalObjectInput(
        map['sharingProfile'],
        ResourceSharingProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
