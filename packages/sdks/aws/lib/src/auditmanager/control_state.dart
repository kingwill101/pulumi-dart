// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_control_mapping_source.dart';

/// Input properties used for looking up and filtering Control resources.
class const ControlState({
  /// Recommended actions to carry out if the control isn't fulfilled.
  final pulumi.Input<String?>? actionPlanInstructions,

  /// Title of the action plan for remediating the control.
  final pulumi.Input<String?>? actionPlanTitle,

  /// ARN of the control.
  final pulumi.Input<String?>? arn,

  /// Data mapping sources. See `controlMappingSources` below.
  final pulumi.Input<List<ControlControlMappingSource>?>? controlMappingSources,

  /// Description of the control.
  final pulumi.Input<String?>? description,

  /// Name of the control.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the control. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Steps to follow to determine if the control is satisfied.
  final pulumi.Input<String?>? testingInformation,

  /// Type of control, such as a custom control or a standard control.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionPlanInstructions': ?actionPlanInstructions,
      'actionPlanTitle': ?actionPlanTitle,
      'arn': ?arn,
      'controlMappingSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ControlControlMappingSource>,
            List<Map<String, dynamic>>
          >(
            controlMappingSources,
            (value) =>
                pulumi.Input.encodeList<
                  ControlControlMappingSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'testingInformation': ?testingInformation,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionPlanInstructions: pulumi.decodeOptionalInput(
        map['actionPlanInstructions'],
        pulumi.decodeString,
      ),
      actionPlanTitle: pulumi.decodeOptionalInput(
        map['actionPlanTitle'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      controlMappingSources: pulumi.decodeOptionalInput(
        map['controlMappingSources'],
        (value) =>
            pulumi.decodeObjectList(value, ControlControlMappingSource.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      testingInformation: pulumi.decodeOptionalInput(
        map['testingInformation'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
