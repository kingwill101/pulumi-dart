// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'findings_refinement_deployment_detection_exclusion_application.dart';

/// {@template pulumi_chronicle_findings_refinement_deployment_findings_refinement_deployment_args_doc}
/// The set of arguments for FindingsRefinementDeployment.
/// {@endtemplate}
/// {@macro pulumi_chronicle_findings_refinement_deployment_findings_refinement_deployment_args_doc}
class const FindingsRefinementDeploymentArgs({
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
  required final pulumi.Input<String> findingsRefinement,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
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
      'findingsRefinement': findingsRefinement,
      'instance': instance,
      'location': location,
      'project': ?project,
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
      findingsRefinement: pulumi.decodeInput(
        map['findingsRefinement'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
