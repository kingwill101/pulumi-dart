// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_control_mapping_source.dart';

/// Result data returned by getControl.
class const GetControlResult({
  /// Recommended actions to carry out if the control isn't fulfilled.
  final String? actionPlanInstructions,

  /// Title of the action plan for remediating the control.
  final String? actionPlanTitle,

  /// ARN of the control.
  final String? arn,

  /// Data mapping sources for the control.
  final List<GetControlControlMappingSource>? controlMappingSources,

  /// Description of the control.
  final String? description,

  /// Unique identifier for the control.
  final String? id,
  final String? name,
  final String? region,

  /// Map of tags assigned to the control.
  final Map<String, String>? tags,

  /// Steps to follow to determine if the control is satisfied.
  final String? testingInformation,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionPlanInstructions': ?actionPlanInstructions,
      'actionPlanTitle': ?actionPlanTitle,
      'arn': ?arn,
      'controlMappingSources': ?switch (controlMappingSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlControlMappingSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'testingInformation': ?testingInformation,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionPlanInstructions: pulumi.decodeOptional(
        map['actionPlanInstructions'],
        pulumi.decodeString,
      ),
      actionPlanTitle: pulumi.decodeOptional(
        map['actionPlanTitle'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      controlMappingSources: pulumi.decodeOptional(
        map['controlMappingSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlControlMappingSource.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      testingInformation: pulumi.decodeOptional(
        map['testingInformation'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
