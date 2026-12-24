// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_key_value_pairs.dart';

/// Volume group properties
class const VolumeGroupMetaData({
  /// Application specific identifier
  final pulumi.Input<String?>? applicationIdentifier,

  /// Application Type
  final pulumi.Input<dynamic>? applicationType,

  /// Application specific placement rules for the volume group
  final pulumi.Input<List<PlacementKeyValuePairs>?>? globalPlacementRules,

  /// Group Description
  final pulumi.Input<String?>? groupDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationIdentifier': ?applicationIdentifier,
      'applicationType': ?applicationType,
      'globalPlacementRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlacementKeyValuePairs>,
            List<Map<String, dynamic>>
          >(
            globalPlacementRules,
            (value) =>
                pulumi.Input.encodeList<
                  PlacementKeyValuePairs,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupDescription': ?groupDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationIdentifier: pulumi.decodeOptionalInput(
        map['applicationIdentifier'],
        pulumi.decodeString,
      ),
      applicationType: pulumi.decodeOptionalInput(
        map['applicationType'],
        (value) => value,
      ),
      globalPlacementRules: pulumi.decodeOptionalInput(
        map['globalPlacementRules'],
        (value) =>
            pulumi.decodeObjectList(value, PlacementKeyValuePairs.fromMap),
      ),
      groupDescription: pulumi.decodeOptionalInput(
        map['groupDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
