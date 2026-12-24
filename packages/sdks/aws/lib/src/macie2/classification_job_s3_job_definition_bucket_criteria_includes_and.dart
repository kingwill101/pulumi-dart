// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition_bucket_criteria_includes_and_simple_criterion.dart';
import 'classification_job_s3_job_definition_bucket_criteria_includes_and_tag_criterion.dart';

class const ClassificationJobS3JobDefinitionBucketCriteriaIncludesAnd({
  /// Property-based condition that defines a property, operator, and one or more values for including or excluding an S3 bucket from the job. See `includes.simple_criterion` Block for details.
  final pulumi.Input<
    ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndSimpleCriterion?
  >?
  simpleCriterion,

  /// Tag-based condition that defines the operator and tag keys or tag key and value pairs for including or excluding an S3 bucket from the job. See `includes.tag_criterion` Block for details.
  final pulumi.Input<
    ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndTagCriterion?
  >?
  tagCriterion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'simpleCriterion':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndSimpleCriterion,
            Map<String, dynamic>
          >(simpleCriterion, (value) => value.toMap()),
      'tagCriterion':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndTagCriterion,
            Map<String, dynamic>
          >(tagCriterion, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      simpleCriterion: pulumi.decodeOptionalObjectInput(
        map['simpleCriterion'],
        ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndSimpleCriterion
            .fromMap,
      ),
      tagCriterion: pulumi.decodeOptionalObjectInput(
        map['tagCriterion'],
        ClassificationJobS3JobDefinitionBucketCriteriaIncludesAndTagCriterion
            .fromMap,
      ),
    );
  }
}
