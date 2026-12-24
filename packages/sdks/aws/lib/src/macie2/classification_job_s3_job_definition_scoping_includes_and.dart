// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition_scoping_includes_and_simple_scope_term.dart';
import 'classification_job_s3_job_definition_scoping_includes_and_tag_scope_term.dart';

class const ClassificationJobS3JobDefinitionScopingIncludesAnd({
  /// Property-based condition that defines a property, operator, and one or more values for including or excluding an object from the job. See `includes.simple_scope_term` Block for details.
  final pulumi.Input<
    ClassificationJobS3JobDefinitionScopingIncludesAndSimpleScopeTerm?
  >?
  simpleScopeTerm,

  /// Tag-based condition that defines the operator and tag keys or tag key and value pairs for including or excluding an object from the job. See `includes.tag_scope_term` Block for details.
  final pulumi.Input<
    ClassificationJobS3JobDefinitionScopingIncludesAndTagScopeTerm?
  >?
  tagScopeTerm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'simpleScopeTerm':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionScopingIncludesAndSimpleScopeTerm,
            Map<String, dynamic>
          >(simpleScopeTerm, (value) => value.toMap()),
      'tagScopeTerm':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinitionScopingIncludesAndTagScopeTerm,
            Map<String, dynamic>
          >(tagScopeTerm, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      simpleScopeTerm: pulumi.decodeOptionalObjectInput(
        map['simpleScopeTerm'],
        ClassificationJobS3JobDefinitionScopingIncludesAndSimpleScopeTerm
            .fromMap,
      ),
      tagScopeTerm: pulumi.decodeOptionalObjectInput(
        map['tagScopeTerm'],
        ClassificationJobS3JobDefinitionScopingIncludesAndTagScopeTerm.fromMap,
      ),
    );
  }
}
