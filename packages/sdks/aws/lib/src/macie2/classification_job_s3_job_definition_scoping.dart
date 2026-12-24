// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition_scoping_excludes.dart';
import 'classification_job_s3_job_definition_scoping_includes.dart';

class const ClassificationJobS3JobDefinitionScoping({
  /// Property- or tag-based conditions that determine which objects to exclude from the analysis. See `scoping.excludes` Block for details.
  final pulumi.Input<ClassificationJobS3JobDefinitionScopingExcludes?>?
  excludes,

  /// Property- or tag-based conditions that determine which objects to include in the analysis. See `scoping.includes` Block for details.
  final pulumi.Input<ClassificationJobS3JobDefinitionScopingIncludes?>?
  includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionScopingExcludes,
            Map<String, dynamic>
          >(excludes, (value) => value.toMap()),
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionScopingIncludes,
            Map<String, dynamic>
          >(includes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludes: pulumi.decodeOptionalObjectInput(
        map['excludes'],
        ClassificationJobS3JobDefinitionScopingExcludes.fromMap,
      ),
      includes: pulumi.decodeOptionalObjectInput(
        map['includes'],
        ClassificationJobS3JobDefinitionScopingIncludes.fromMap,
      ),
    );
  }
}
