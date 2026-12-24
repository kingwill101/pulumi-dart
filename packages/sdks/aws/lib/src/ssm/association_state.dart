// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'association_output_location.dart';
import 'association_target.dart';

/// Input properties used for looking up and filtering Association resources.
class const AssociationState({
  /// By default, when you create a new or update associations, the system runs it immediately and then according to the schedule you specified. Enable this option if you do not want an association to run immediately after you create or update it. This parameter is not supported for rate expressions. Default: `false`.
  final pulumi.Input<bool?>? applyOnlyAtCronInterval,

  /// The ARN of the SSM association
  final pulumi.Input<String?>? arn,

  /// The ID of the SSM association.
  final pulumi.Input<String?>? associationId,

  /// The descriptive name for the association.
  final pulumi.Input<String?>? associationName,

  /// Specify the target for the association. This target is required for associations that use an `Automation` document and target resources by using rate controls. This should be set to the SSM document `parameter` that will define how your automation will branch out.
  final pulumi.Input<String?>? automationTargetParameterName,

  /// One or more Systems Manager Change Calendar names. The association runs only when the Change Calendar is open.
  final pulumi.Input<List<String>?>? calendarNames,

  /// The compliance severity for the association. Can be one of the following: `UNSPECIFIED`, `LOW`, `MEDIUM`, `HIGH` or `CRITICAL`
  final pulumi.Input<String?>? complianceSeverity,

  /// The document version you want to associate with the target(s). Can be a specific version or the default version.
  final pulumi.Input<String?>? documentVersion,

  /// The maximum number of targets allowed to run the association at the same time. You can specify a number, for example 10, or a percentage of the target set, for example 10%.
  final pulumi.Input<String?>? maxConcurrency,

  /// The number of errors that are allowed before the system stops sending requests to run the association on additional targets. You can specify a number, for example 10, or a percentage of the target set, for example 10%. If you specify a threshold of 3, the stop command is sent when the fourth error is returned. If you specify a threshold of 10% for 50 associations, the stop command is sent when the sixth error is returned.
  final pulumi.Input<String?>? maxErrors,

  /// The name of the SSM document to apply.
  final pulumi.Input<String?>? name,

  /// An output location block. Output Location is documented below.
  final pulumi.Input<AssociationOutputLocation?>? outputLocation,

  /// A block of arbitrary string parameters to pass to the SSM document.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A [cron or rate expression](https://docs.aws.amazon.com/systems-manager/latest/userguide/reference-cron-and-rate-expressions.html) that specifies when the association runs.
  final pulumi.Input<String?>? scheduleExpression,

  /// The mode for generating association compliance. You can specify `AUTO` or `MANUAL`.
  final pulumi.Input<String?>? syncCompliance,

  /// A map of tags to assign to the object. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// A block containing the targets of the SSM association. Targets are documented below. AWS currently supports a maximum of 5 targets.
  final pulumi.Input<List<AssociationTarget>?>? targets,

  /// The number of seconds to wait for the association status to be `Success`. If `Success` status is not reached within the given time, create operation will fail.
  ///
  /// Output Location (`outputLocation`) is an S3 bucket where you want to store the results of this association:
  final pulumi.Input<int?>? waitForSuccessTimeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyOnlyAtCronInterval': ?applyOnlyAtCronInterval,
      'arn': ?arn,
      'associationId': ?associationId,
      'associationName': ?associationName,
      'automationTargetParameterName': ?automationTargetParameterName,
      'calendarNames': ?calendarNames,
      'complianceSeverity': ?complianceSeverity,
      'documentVersion': ?documentVersion,
      'maxConcurrency': ?maxConcurrency,
      'maxErrors': ?maxErrors,
      'name': ?name,
      'outputLocation':
          ?pulumi.Input.mapOptionalInputValue<
            AssociationOutputLocation,
            Map<String, dynamic>
          >(outputLocation, (value) => value.toMap()),
      'parameters': ?parameters,
      'region': ?region,
      'scheduleExpression': ?scheduleExpression,
      'syncCompliance': ?syncCompliance,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssociationTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  AssociationTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'waitForSuccessTimeoutSeconds': ?waitForSuccessTimeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyOnlyAtCronInterval: pulumi.decodeOptionalInput(
        map['applyOnlyAtCronInterval'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      associationName: pulumi.decodeOptionalInput(
        map['associationName'],
        pulumi.decodeString,
      ),
      automationTargetParameterName: pulumi.decodeOptionalInput(
        map['automationTargetParameterName'],
        pulumi.decodeString,
      ),
      calendarNames: pulumi.decodeOptionalInput(
        map['calendarNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      complianceSeverity: pulumi.decodeOptionalInput(
        map['complianceSeverity'],
        pulumi.decodeString,
      ),
      documentVersion: pulumi.decodeOptionalInput(
        map['documentVersion'],
        pulumi.decodeString,
      ),
      maxConcurrency: pulumi.decodeOptionalInput(
        map['maxConcurrency'],
        pulumi.decodeString,
      ),
      maxErrors: pulumi.decodeOptionalInput(
        map['maxErrors'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputLocation: pulumi.decodeOptionalObjectInput(
        map['outputLocation'],
        AssociationOutputLocation.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduleExpression: pulumi.decodeOptionalInput(
        map['scheduleExpression'],
        pulumi.decodeString,
      ),
      syncCompliance: pulumi.decodeOptionalInput(
        map['syncCompliance'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(value, AssociationTarget.fromMap),
      ),
      waitForSuccessTimeoutSeconds: pulumi.decodeOptionalInput(
        map['waitForSuccessTimeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
