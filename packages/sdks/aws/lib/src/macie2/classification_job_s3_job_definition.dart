// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition_bucket_criteria.dart';
import 'classification_job_s3_job_definition_bucket_definition.dart';
import 'classification_job_s3_job_definition_scoping.dart';

class const ClassificationJobS3JobDefinition({
  /// Property- and tag-based conditions that determine which S3 buckets to include or exclude from the analysis. Conflicts with `bucketDefinitions`. See `bucketCriteria` Block for details.
  final pulumi.Input<ClassificationJobS3JobDefinitionBucketCriteria?>?
  bucketCriteria,

  /// Array of objects, one for each AWS account that owns buckets to analyze. Each object specifies the account ID for an account and one or more buckets to analyze for the account. Conflicts with `bucketCriteria`. See `bucketDefinitions` Block for details.
  final pulumi.Input<List<ClassificationJobS3JobDefinitionBucketDefinition>?>?
  bucketDefinitions,

  /// Property- and tag-based conditions that determine which objects to include or exclude from the analysis. See `scoping` Block for details.
  final pulumi.Input<ClassificationJobS3JobDefinitionScoping?>? scoping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionBucketCriteria,
            Map<String, dynamic>
          >(bucketCriteria, (value) => value.toMap()),
      'bucketDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClassificationJobS3JobDefinitionBucketDefinition>,
            List<Map<String, dynamic>>
          >(
            bucketDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  ClassificationJobS3JobDefinitionBucketDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scoping':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionScoping,
            Map<String, dynamic>
          >(scoping, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketCriteria: pulumi.decodeOptionalObjectInput(
        map['bucketCriteria'],
        ClassificationJobS3JobDefinitionBucketCriteria.fromMap,
      ),
      bucketDefinitions: pulumi.decodeOptionalInput(
        map['bucketDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          ClassificationJobS3JobDefinitionBucketDefinition.fromMap,
        ),
      ),
      scoping: pulumi.decodeOptionalObjectInput(
        map['scoping'],
        ClassificationJobS3JobDefinitionScoping.fromMap,
      ),
    );
  }
}
