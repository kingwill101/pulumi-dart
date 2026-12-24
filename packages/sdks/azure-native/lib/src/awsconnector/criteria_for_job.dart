// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'simple_criterion_for_job.dart';
import 'tag_criterion_for_job.dart';

/// Definition of CriteriaForJob
class const CriteriaForJob({
  /// &lt;p&gt;A property-based condition that defines a property, operator, and one or more values for including or excluding buckets from the job.&lt;/p&gt;
  final pulumi.Input<SimpleCriterionForJob?>? simpleCriterion,

  /// &lt;p&gt;A tag-based condition that defines an operator and tag keys, tag values, or tag key and value pairs for including or excluding buckets from the job.&lt;/p&gt;
  final pulumi.Input<TagCriterionForJob?>? tagCriterion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'simpleCriterion':
          ?pulumi.Input.mapOptionalInputValue<
            SimpleCriterionForJob,
            Map<String, dynamic>
          >(simpleCriterion, (value) => value.toMap()),
      'tagCriterion':
          ?pulumi.Input.mapOptionalInputValue<
            TagCriterionForJob,
            Map<String, dynamic>
          >(tagCriterion, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      simpleCriterion: pulumi.decodeOptionalObjectInput(
        map['simpleCriterion'],
        SimpleCriterionForJob.fromMap,
      ),
      tagCriterion: pulumi.decodeOptionalObjectInput(
        map['tagCriterion'],
        TagCriterionForJob.fromMap,
      ),
    );
  }
}
