// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'helm_release_properties_definition_response.dart';
import 'object_reference_definition_response.dart';
import 'object_status_condition_definition_response.dart';

/// Statuses of objects deployed by the user-specified kustomizations from the git repository.
class const ObjectStatusDefinitionResponse({
  /// Object reference to the Kustomization that applied this object
  final pulumi.Input<ObjectReferenceDefinitionResponse?>? appliedBy,

  /// Compliance state of the applied object showing whether the applied object has come into a ready state on the cluster.
  final pulumi.Input<String?>? complianceState,

  /// Additional properties that are provided from objects of the HelmRelease kind
  final pulumi.Input<HelmReleasePropertiesDefinitionResponse?>?
  helmReleaseProperties,

  /// Kind of the applied object
  final pulumi.Input<String?>? kind,

  /// Name of the applied object
  final pulumi.Input<String?>? name,

  /// Namespace of the applied object
  final pulumi.Input<String?>? namespace,

  /// List of Kubernetes object status conditions present on the cluster
  final pulumi.Input<List<ObjectStatusConditionDefinitionResponse>?>?
  statusConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedBy':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectReferenceDefinitionResponse,
            Map<String, dynamic>
          >(appliedBy, (value) => value.toMap()),
      'complianceState': ?complianceState,
      'helmReleaseProperties':
          ?pulumi.Input.mapOptionalInputValue<
            HelmReleasePropertiesDefinitionResponse,
            Map<String, dynamic>
          >(helmReleaseProperties, (value) => value.toMap()),
      'kind': ?kind,
      'name': ?name,
      'namespace': ?namespace,
      'statusConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ObjectStatusConditionDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            statusConditions,
            (value) =>
                pulumi.Input.encodeList<
                  ObjectStatusConditionDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliedBy: pulumi.decodeOptionalObjectInput(
        map['appliedBy'],
        ObjectReferenceDefinitionResponse.fromMap,
      ),
      complianceState: pulumi.decodeOptionalInput(
        map['complianceState'],
        pulumi.decodeString,
      ),
      helmReleaseProperties: pulumi.decodeOptionalObjectInput(
        map['helmReleaseProperties'],
        HelmReleasePropertiesDefinitionResponse.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      statusConditions: pulumi.decodeOptionalInput(
        map['statusConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          ObjectStatusConditionDefinitionResponse.fromMap,
        ),
      ),
    );
  }
}
