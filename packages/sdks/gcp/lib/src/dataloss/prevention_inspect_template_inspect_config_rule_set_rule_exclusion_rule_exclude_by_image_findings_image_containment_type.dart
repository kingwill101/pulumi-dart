// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByImageFindingsImageContainmentType({
  /// Defines a condition where one bounding box encloses another.
  final pulumi.Input<Map<String, dynamic>?>? encloses,

  /// Defines a condition where one bounding box is fully inside another.
  final pulumi.Input<Map<String, dynamic>?>? fullyInside,

  /// Defines a condition for overlapping bounding boxes.
  final pulumi.Input<Map<String, dynamic>?>? overlaps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encloses': ?encloses,
      'fullyInside': ?fullyInside,
      'overlaps': ?overlaps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encloses: pulumi.decodeOptionalInput(
        map['encloses'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      fullyInside: pulumi.decodeOptionalInput(
        map['fullyInside'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      overlaps: pulumi.decodeOptionalInput(
        map['overlaps'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
