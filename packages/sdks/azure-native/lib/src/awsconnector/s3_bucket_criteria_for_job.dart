// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'criteria_block_for_job.dart';

/// Definition of S3BucketCriteriaForJob
class const S3BucketCriteriaForJob({
  /// &lt;p&gt;The property- and tag-based conditions that determine which buckets to exclude from the job.&lt;/p&gt;
  final pulumi.Input<CriteriaBlockForJob?>? excludes,

  /// &lt;p&gt;The property- and tag-based conditions that determine which buckets to include in the job.&lt;/p&gt;
  final pulumi.Input<CriteriaBlockForJob?>? includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            CriteriaBlockForJob,
            Map<String, dynamic>
          >(excludes, (value) => value.toMap()),
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            CriteriaBlockForJob,
            Map<String, dynamic>
          >(includes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludes: pulumi.decodeOptionalObjectInput(
        map['excludes'],
        CriteriaBlockForJob.fromMap,
      ),
      includes: pulumi.decodeOptionalObjectInput(
        map['includes'],
        CriteriaBlockForJob.fromMap,
      ),
    );
  }
}
