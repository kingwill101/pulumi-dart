// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scaling_plan_application_source_tag_filter.dart';

class const ScalingPlanApplicationSource({
  /// ARN of a AWS CloudFormation stack.
  final pulumi.Input<String?>? cloudformationStackArn,

  /// Set of tags.
  final pulumi.Input<List<ScalingPlanApplicationSourceTagFilter>?>? tagFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudformationStackArn': ?cloudformationStackArn,
      'tagFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScalingPlanApplicationSourceTagFilter>,
            List<Map<String, dynamic>>
          >(
            tagFilters,
            (value) =>
                pulumi.Input.encodeList<
                  ScalingPlanApplicationSourceTagFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudformationStackArn: pulumi.decodeOptionalInput(
        map['cloudformationStackArn'],
        pulumi.decodeString,
      ),
      tagFilters: pulumi.decodeOptionalInput(
        map['tagFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          ScalingPlanApplicationSourceTagFilter.fromMap,
        ),
      ),
    );
  }
}
