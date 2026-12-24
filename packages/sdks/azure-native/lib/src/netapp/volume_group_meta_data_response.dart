// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_key_value_pairs_response.dart';

/// Volume group properties
class const VolumeGroupMetaDataResponse({
  /// Application specific identifier
  final pulumi.Input<String?>? applicationIdentifier,

  /// Application Type
  final pulumi.Input<String?>? applicationType,

  /// Application specific placement rules for the volume group
  final pulumi.Input<List<PlacementKeyValuePairsResponse>?>?
  globalPlacementRules,

  /// Group Description
  final pulumi.Input<String?>? groupDescription,

  /// Number of volumes in volume group
  required final pulumi.Input<double> volumesCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationIdentifier': ?applicationIdentifier,
      'applicationType': ?applicationType,
      'globalPlacementRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlacementKeyValuePairsResponse>,
            List<Map<String, dynamic>>
          >(
            globalPlacementRules,
            (value) =>
                pulumi.Input.encodeList<
                  PlacementKeyValuePairsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupDescription': ?groupDescription,
      'volumesCount': volumesCount,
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
        pulumi.decodeString,
      ),
      globalPlacementRules: pulumi.decodeOptionalInput(
        map['globalPlacementRules'],
        (value) => pulumi.decodeObjectList(
          value,
          PlacementKeyValuePairsResponse.fromMap,
        ),
      ),
      groupDescription: pulumi.decodeOptionalInput(
        map['groupDescription'],
        pulumi.decodeString,
      ),
      volumesCount: pulumi.decodeInput(
        map['volumesCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
