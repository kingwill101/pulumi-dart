// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'placement_v1_property_selector_requirement.dart';

/// PropertySelector helps user specify property requirements when picking clusters for resource placement.
class const PlacementV1PropertySelector({
  /// MatchExpressions is an array of PropertySelectorRequirements. The requirements are AND'd.
  required final pulumi.Input<List<PlacementV1PropertySelectorRequirement>>
  matchExpressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchExpressions':
          pulumi.Input.mapInputValue<
            List<PlacementV1PropertySelectorRequirement>,
            List<Map<String, dynamic>>
          >(
            matchExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  PlacementV1PropertySelectorRequirement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchExpressions: pulumi.decodeInput(
        map['matchExpressions'],
        (value) => pulumi.decodeObjectList(
          value,
          PlacementV1PropertySelectorRequirement.fromMap,
        ),
      ),
    );
  }
}
