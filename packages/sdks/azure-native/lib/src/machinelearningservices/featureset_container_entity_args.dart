// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'featureset_container_properties.dart';

/// {@template pulumi_machinelearningservices_featureset_container_entity_args_doc}
/// The set of arguments for FeaturesetContainerEntity.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_featureset_container_entity_args_doc}
class const FeaturesetContainerEntityArgs({
  /// Container name. This is case-sensitive.
  final pulumi.Input<String?>? name,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<FeaturesetContainerProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          pulumi.Input.mapInputValue<
            FeaturesetContainerProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        FeaturesetContainerProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
