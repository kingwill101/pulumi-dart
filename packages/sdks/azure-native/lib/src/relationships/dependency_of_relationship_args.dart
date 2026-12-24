// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dependency_of_relationship_properties.dart';

/// {@template pulumi_relationships_dependency_of_relationship_args_doc}
/// The set of arguments for DependencyOfRelationship.
/// {@endtemplate}
/// {@macro pulumi_relationships_dependency_of_relationship_args_doc}
class const DependencyOfRelationshipArgs({
  /// Name of dependencyOf relationship.
  final pulumi.Input<String?>? name,

  /// The resource-specific properties for this resource.
  final pulumi.Input<DependencyOfRelationshipProperties?>? properties,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DependencyOfRelationshipProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DependencyOfRelationshipProperties.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
