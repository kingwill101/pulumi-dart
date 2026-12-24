// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_properties.dart';

/// {@template pulumi_migrate_private_endpoint_connection_args_doc}
/// The set of arguments for PrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_migrate_private_endpoint_connection_args_doc}
class const PrivateEndpointConnectionArgs({
  /// For optimistic concurrency control.
  final pulumi.Input<String?>? eTag,

  /// Unique name of a private endpoint connection within a project.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,

  /// Properties of the private endpoint endpoint connection.
  required final pulumi.Input<PrivateEndpointConnectionProperties> properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'projectName': projectName,
      'properties':
          pulumi.Input.mapInputValue<
            PrivateEndpointConnectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      privateEndpointConnectionName: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        PrivateEndpointConnectionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
