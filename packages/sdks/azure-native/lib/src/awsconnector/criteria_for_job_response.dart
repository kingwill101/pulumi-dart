// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'simple_criterion_for_job_response.dart';
import 'tag_criterion_for_job_response.dart';

/// Definition of CriteriaForJob
class const CriteriaForJobResponse({
  /// &lt;p&gt;A property-based condition that defines a property, operator, and one or more values for including or excluding buckets from the job.&lt;/p&gt;
  final pulumi.Input<SimpleCriterionForJobResponse?>? simpleCriterion,

  /// &lt;p&gt;A tag-based condition that defines an operator and tag keys, tag values, or tag key and value pairs for including or excluding buckets from the job.&lt;/p&gt;
  final pulumi.Input<TagCriterionForJobResponse?>? tagCriterion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'simpleCriterion':
          ?pulumi.Input.mapOptionalInputValue<
            SimpleCriterionForJobResponse,
            Map<String, dynamic>
          >(simpleCriterion, (value) => value.toMap()),
      'tagCriterion':
          ?pulumi.Input.mapOptionalInputValue<
            TagCriterionForJobResponse,
            Map<String, dynamic>
          >(tagCriterion, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      simpleCriterion: pulumi.decodeOptionalObjectInput(
        map['simpleCriterion'],
        SimpleCriterionForJobResponse.fromMap,
      ),
      tagCriterion: pulumi.decodeOptionalObjectInput(
        map['tagCriterion'],
        TagCriterionForJobResponse.fromMap,
      ),
    );
  }
}
