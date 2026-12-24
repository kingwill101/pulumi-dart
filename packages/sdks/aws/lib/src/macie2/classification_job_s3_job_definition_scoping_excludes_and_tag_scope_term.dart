// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition_scoping_excludes_and_tag_scope_term_tag_value.dart';

class const ClassificationJobS3JobDefinitionScopingExcludesAndTagScopeTerm({
  /// Operator to use in the condition.
  final pulumi.Input<String?>? comparator,

  /// Tag key to use in the condition. The only valid value is `TAG`.
  final pulumi.Input<String?>? key,

  /// Tag keys or tag key and value pairs to use in the condition. See `s3_job_definition.scoping.includes.and.tag_scope_term.tag_values` Block for details.
  final pulumi.Input<
    List<
      ClassificationJobS3JobDefinitionScopingExcludesAndTagScopeTermTagValue
    >?
  >?
  tagValues,

  /// Type of object to apply the condition to. The only valid value is `S3_OBJECT`. The AWS API requires this argument when `tagScopeTerm` is used.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparator': ?comparator,
      'key': ?key,
      'tagValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClassificationJobS3JobDefinitionScopingExcludesAndTagScopeTermTagValue
            >,
            List<Map<String, dynamic>>
          >(
            tagValues,
            (value) =>
                pulumi.Input.encodeList<
                  ClassificationJobS3JobDefinitionScopingExcludesAndTagScopeTermTagValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparator: pulumi.decodeOptionalInput(
        map['comparator'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      tagValues: pulumi.decodeOptionalInput(
        map['tagValues'],
        (value) => pulumi.decodeObjectList(
          value,
          ClassificationJobS3JobDefinitionScopingExcludesAndTagScopeTermTagValue
              .fromMap,
        ),
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
