// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_comparator_enum_value_response.dart';
import 'tag_criterion_pair_for_job_response.dart';

/// Definition of TagCriterionForJob
class const TagCriterionForJobResponse({
  /// &lt;p&gt;The operator to use in the condition. Valid values are EQ (equals) and NE (not equals).&lt;/p&gt;
  final pulumi.Input<JobComparatorEnumValueResponse?>? comparator,

  /// &lt;p&gt;The tag keys, tag values, or tag key and value pairs to use in the condition.&lt;/p&gt;
  final pulumi.Input<List<TagCriterionPairForJobResponse>?>? tagValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparator':
          ?pulumi.Input.mapOptionalInputValue<
            JobComparatorEnumValueResponse,
            Map<String, dynamic>
          >(comparator, (value) => value.toMap()),
      'tagValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagCriterionPairForJobResponse>,
            List<Map<String, dynamic>>
          >(
            tagValues,
            (value) =>
                pulumi.Input.encodeList<
                  TagCriterionPairForJobResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparator: pulumi.decodeOptionalObjectInput(
        map['comparator'],
        JobComparatorEnumValueResponse.fromMap,
      ),
      tagValues: pulumi.decodeOptionalInput(
        map['tagValues'],
        (value) => pulumi.decodeObjectList(
          value,
          TagCriterionPairForJobResponse.fromMap,
        ),
      ),
    );
  }
}
