// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_view_status.dart';
import 'proximity_placement_group_properties_intent.dart';

/// {@template pulumi_compute_proximity_placement_group_args_doc}
/// The set of arguments for ProximityPlacementGroup.
/// {@endtemplate}
/// {@macro pulumi_compute_proximity_placement_group_args_doc}
class const ProximityPlacementGroupArgs({
  /// Describes colocation status of the Proximity Placement Group.
  final pulumi.Input<InstanceViewStatus?>? colocationStatus,

  /// Specifies the user intent of the proximity placement group.
  final pulumi.Input<ProximityPlacementGroupPropertiesIntent?>? intent,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the proximity placement group.
  final pulumi.Input<String?>? proximityPlacementGroupName,

  /// Specifies the type of the proximity placement group. Possible values are: **Standard** : Co-locate resources within an Azure region or Availability Zone. **Ultra** : For future use.
  final pulumi.Input<dynamic>? proximityPlacementGroupType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The availability zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colocationStatus':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceViewStatus,
            Map<String, dynamic>
          >(colocationStatus, (value) => value.toMap()),
      'intent':
          ?pulumi.Input.mapOptionalInputValue<
            ProximityPlacementGroupPropertiesIntent,
            Map<String, dynamic>
          >(intent, (value) => value.toMap()),
      'location': ?location,
      'proximityPlacementGroupName': ?proximityPlacementGroupName,
      'proximityPlacementGroupType': ?proximityPlacementGroupType,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colocationStatus: pulumi.decodeOptionalObjectInput(
        map['colocationStatus'],
        InstanceViewStatus.fromMap,
      ),
      intent: pulumi.decodeOptionalObjectInput(
        map['intent'],
        ProximityPlacementGroupPropertiesIntent.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      proximityPlacementGroupName: pulumi.decodeOptionalInput(
        map['proximityPlacementGroupName'],
        pulumi.decodeString,
      ),
      proximityPlacementGroupType: pulumi.decodeOptionalInput(
        map['proximityPlacementGroupType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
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
