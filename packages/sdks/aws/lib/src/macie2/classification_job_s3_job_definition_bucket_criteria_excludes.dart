// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition_bucket_criteria_excludes_and.dart';

class const ClassificationJobS3JobDefinitionBucketCriteriaExcludes({
  /// Array of conditions, one for each condition that determines which objects to include or exclude from the job. See `scoping.excludes.and` Block for details.
  final pulumi.Input<
    List<ClassificationJobS3JobDefinitionBucketCriteriaExcludesAnd>?
  >?
  ands,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClassificationJobS3JobDefinitionBucketCriteriaExcludesAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  ClassificationJobS3JobDefinitionBucketCriteriaExcludesAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeOptionalInput(
        map['ands'],
        (value) => pulumi.decodeObjectList(
          value,
          ClassificationJobS3JobDefinitionBucketCriteriaExcludesAnd.fromMap,
        ),
      ),
    );
  }
}
