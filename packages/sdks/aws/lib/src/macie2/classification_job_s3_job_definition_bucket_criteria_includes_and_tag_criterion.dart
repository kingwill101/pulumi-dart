// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition_bucket_criteria_includes_and_tag_criterion_tag_value.dart';

class const ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndTagCriterion({
  /// Operator to use in the condition. Valid combinations of values are available in the [AWS Documentation](https://docs.aws.amazon.com/macie/latest/APIReference/jobs.html#jobs-model-jobcomparator).
  final pulumi.Input<String?>? comparator,

  /// Tag key and value pairs to use in the condition. One or more blocks are allowed. See `s3_job_definition.bucket_criteria.includes.and.tag_criterion.tag_values` Block for details.
  final pulumi.Input<
    List<
      ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndTagCriterionTagValue
    >?
  >?
  tagValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparator': ?comparator,
      'tagValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndTagCriterionTagValue
            >,
            List<Map<String, dynamic>>
          >(
            tagValues,
            (value) =>
                pulumi.Input.encodeList<
                  ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndTagCriterionTagValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparator: pulumi.decodeOptionalInput(
        map['comparator'],
        pulumi.decodeString,
      ),
      tagValues: pulumi.decodeOptionalInput(
        map['tagValues'],
        (value) => pulumi.decodeObjectList(
          value,
          ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndTagCriterionTagValue
              .fromMap,
        ),
      ),
    );
  }
}
