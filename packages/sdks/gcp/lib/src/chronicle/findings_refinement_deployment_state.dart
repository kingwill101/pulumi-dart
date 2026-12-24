// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'findings_refinement_deployment_detection_exclusion_application.dart';

/// Input properties used for looking up and filtering FindingsRefinementDeployment resources.
class const FindingsRefinementDeploymentState({
  /// The archive state of the findings refinement deployment.
  /// Cannot be set to true unless enabled is set to false.
  /// If currently set to true, enabled cannot be updated to true.
  final pulumi.Input<bool?>? archived,

  /// Describes the detectors a detection exclusion is applied to.
  /// Structure is documented below.
  final pulumi.Input<
    FindingsRefinementDeploymentDetectionExclusionApplication?
  >?
  detectionExclusionApplication,

  /// Whether the findings refinement is currently deployed continuously against
  /// incoming findings.
  final pulumi.Input<bool?>? enabled,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? findingsRefinement,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// The resource name of the findings refinement deployment.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/findingsRefinements/{findings_refinement}/deployment
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The timestamp when the findings refinement deployment was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archived': ?archived,
      'detectionExclusionApplication':
          ?pulumi.Input.mapOptionalInputValue<
            FindingsRefinementDeploymentDetectionExclusionApplication,
            Map<String, dynamic>
          >(detectionExclusionApplication, (value) => value.toMap()),
      'enabled': ?enabled,
      'findingsRefinement': ?findingsRefinement,
      'instance': ?instance,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archived: pulumi.decodeOptionalInput(map['archived'], pulumi.decodeBool),
      detectionExclusionApplication: pulumi.decodeOptionalObjectInput(
        map['detectionExclusionApplication'],
        FindingsRefinementDeploymentDetectionExclusionApplication.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      findingsRefinement: pulumi.decodeOptionalInput(
        map['findingsRefinement'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
