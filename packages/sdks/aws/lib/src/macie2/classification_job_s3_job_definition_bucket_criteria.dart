// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition_bucket_criteria_excludes.dart';
import 'classification_job_s3_job_definition_bucket_criteria_includes.dart';

class const ClassificationJobS3JobDefinitionBucketCriteria({
  /// Property- or tag-based conditions that determine which S3 buckets to exclude from the analysis. See `bucket_criteria.excludes` Block for details.
  final pulumi.Input<ClassificationJobS3JobDefinitionBucketCriteriaExcludes?>?
  excludes,

  /// Property- or tag-based conditions that determine which S3 buckets to include in the analysis. See `bucket_criteria.includes` Block for details.
  final pulumi.Input<ClassificationJobS3JobDefinitionBucketCriteriaIncludes?>?
  includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionBucketCriteriaExcludes,
            Map<String, dynamic>
          >(excludes, (value) => value.toMap()),
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionBucketCriteriaIncludes,
            Map<String, dynamic>
          >(includes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludes: pulumi.decodeOptionalObjectInput(
        map['excludes'],
        ClassificationJobS3JobDefinitionBucketCriteriaExcludes.fromMap,
      ),
      includes: pulumi.decodeOptionalObjectInput(
        map['includes'],
        ClassificationJobS3JobDefinitionBucketCriteriaIncludes.fromMap,
      ),
    );
  }
}
