// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_parameters.dart';
import 'analysis_permission.dart';
import 'analysis_source_entity.dart';

/// Input properties used for looking up and filtering Analysis resources.
class const AnalysisState({
  /// Identifier for the analysis.
  final pulumi.Input<String?>? analysisId,

  /// ARN of the analysis.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Time that the analysis was created.
  final pulumi.Input<String?>? createdTime,

  /// Time that the analysis was last published.
  final pulumi.Input<String?>? lastPublishedTime,

  /// Time that the analysis was last updated.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// Display name for the analysis.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Parameters for the creation of the analysis, which you want to use to override the default settings. An analysis can have any type of parameters, and some parameters might accept multiple values. See parameters.
  final pulumi.Input<AnalysisParameters?>? parameters,

  /// Set of resource permissions on the analysis. Maximum of 64 items. See permissions.
  final pulumi.Input<List<AnalysisPermission>?>? permissions,

  /// Value that specifies the number of days that Amazon QuickSight waits before it deletes the analysis. Use `0` to force deletion without recovery. Minimum value of `7`. Maximum value of `30`. Default to `30`.
  final pulumi.Input<int?>? recoveryWindowInDays,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Entity that you are using as a source when you create the analysis (template). Only one of `definition` or `sourceEntity` should be configured. See source_entity.
  final pulumi.Input<AnalysisSourceEntity?>? sourceEntity,

  /// Analysis creation status.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of the theme that is being used for this analysis. The theme ARN must exist in the same AWS account where you create the analysis.
  final pulumi.Input<String?>? themeArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisId': ?analysisId,
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'createdTime': ?createdTime,
      'lastPublishedTime': ?lastPublishedTime,
      'lastUpdatedTime': ?lastUpdatedTime,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            AnalysisParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalysisPermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  AnalysisPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryWindowInDays': ?recoveryWindowInDays,
      'region': ?region,
      'sourceEntity':
          ?pulumi.Input.mapOptionalInputValue<
            AnalysisSourceEntity,
            Map<String, dynamic>
          >(sourceEntity, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'themeArn': ?themeArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisId: pulumi.decodeOptionalInput(
        map['analysisId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      lastPublishedTime: pulumi.decodeOptionalInput(
        map['lastPublishedTime'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        AnalysisParameters.fromMap,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, AnalysisPermission.fromMap),
      ),
      recoveryWindowInDays: pulumi.decodeOptionalInput(
        map['recoveryWindowInDays'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceEntity: pulumi.decodeOptionalObjectInput(
        map['sourceEntity'],
        AnalysisSourceEntity.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      themeArn: pulumi.decodeOptionalInput(
        map['themeArn'],
        pulumi.decodeString,
      ),
    );
  }
}
