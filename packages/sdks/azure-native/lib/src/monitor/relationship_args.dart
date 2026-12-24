// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'relationship_properties.dart';

/// {@template pulumi_monitor_relationship_args_doc}
/// The set of arguments for Relationship.
/// {@endtemplate}
/// {@macro pulumi_monitor_relationship_args_doc}
class const RelationshipArgs({
  /// The name of the Azure Monitor Workspace. The name is case insensitive
  required final pulumi.Input<String> azureMonitorWorkspaceName,

  /// Name of health model resource
  required final pulumi.Input<String> healthModelName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<RelationshipProperties?>? properties,

  /// Name of the relationship. Must be unique within a health model. For example, a concatenation of parentEntityName and childEntityName can be used as the name.
  final pulumi.Input<String?>? relationshipName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceName': azureMonitorWorkspaceName,
      'healthModelName': healthModelName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RelationshipProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'relationshipName': ?relationshipName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceName: pulumi.decodeInput(
        map['azureMonitorWorkspaceName'],
        pulumi.decodeString,
      ),
      healthModelName: pulumi.decodeInput(
        map['healthModelName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RelationshipProperties.fromMap,
      ),
      relationshipName: pulumi.decodeOptionalInput(
        map['relationshipName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
