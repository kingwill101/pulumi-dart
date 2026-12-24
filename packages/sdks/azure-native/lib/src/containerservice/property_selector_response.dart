// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'property_selector_requirement_response.dart';

/// PropertySelector helps user specify property requirements when picking clusters for resource placement.
class const PropertySelectorResponse({
  /// MatchExpressions is an array of PropertySelectorRequirements. The requirements are AND'd.
  required final pulumi.Input<List<PropertySelectorRequirementResponse>>
  matchExpressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchExpressions':
          pulumi.Input.mapInputValue<
            List<PropertySelectorRequirementResponse>,
            List<Map<String, dynamic>>
          >(
            matchExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  PropertySelectorRequirementResponse,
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
          PropertySelectorRequirementResponse.fromMap,
        ),
      ),
    );
  }
}
