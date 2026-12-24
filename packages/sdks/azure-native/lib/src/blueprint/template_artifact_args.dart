// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_value.dart';

/// {@template pulumi_blueprint_template_artifact_args_doc}
/// The set of arguments for TemplateArtifact.
/// {@endtemplate}
/// {@macro pulumi_blueprint_template_artifact_args_doc}
class const TemplateArtifactArgs({
  /// Name of the blueprint artifact.
  final pulumi.Input<String?>? artifactName,

  /// Name of the blueprint definition.
  required final pulumi.Input<String> blueprintName,

  /// Artifacts which need to be deployed before the specified artifact.
  final pulumi.Input<List<String>?>? dependsOn,

  /// Multi-line explain this resource.
  final pulumi.Input<String?>? description,

  /// One-liner string explain this resource.
  final pulumi.Input<String?>? displayName,

  /// Specifies the kind of blueprint artifact.
  /// Expected value is 'template'.
  required final pulumi.Input<String> kind,

  /// Resource Manager template blueprint artifact parameter values.
  required final pulumi.Input<Map<String, ParameterValue>> parameters,

  /// If applicable, the name of the resource group placeholder to which the Resource Manager template blueprint artifact will be deployed.
  final pulumi.Input<String?>? resourceGroup,

  /// The scope of the resource. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroup}'), subscription (format: '/subscriptions/{subscriptionId}').
  required final pulumi.Input<String> resourceScope,

  /// The Resource Manager template blueprint artifact body.
  required final pulumi.Input<dynamic> template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactName': ?artifactName,
      'blueprintName': blueprintName,
      'dependsOn': ?dependsOn,
      'description': ?description,
      'displayName': ?displayName,
      'kind': kind,
      'parameters':
          pulumi.Input.mapInputValue<
            Map<String, ParameterValue>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroup': ?resourceGroup,
      'resourceScope': resourceScope,
      'template': template,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactName: pulumi.decodeOptionalInput(
        map['artifactName'],
        pulumi.decodeString,
      ),
      blueprintName: pulumi.decodeInput(
        map['blueprintName'],
        pulumi.decodeString,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(value, ParameterValue.fromMap),
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceScope: pulumi.decodeInput(
        map['resourceScope'],
        pulumi.decodeString,
      ),
      template: pulumi.decodeInput(map['template'], (value) => value),
    );
  }
}
