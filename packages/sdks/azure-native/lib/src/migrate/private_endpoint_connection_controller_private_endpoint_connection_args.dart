// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_state_request_body_properties.dart';

/// {@template pulumi_migrate_private_endpoint_connection_controller_private_endpoint_connection_args_doc}
/// The set of arguments for PrivateEndpointConnectionControllerPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_migrate_private_endpoint_connection_controller_private_endpoint_connection_args_doc}
class const PrivateEndpointConnectionControllerPrivateEndpointConnectionArgs({
  /// Gets the tag for optimistic concurrency control.
  final pulumi.Input<String?>? eTag,

  /// Migrate project name.
  required final pulumi.Input<String> migrateProjectName,

  /// Private endpoint connection name.
  final pulumi.Input<String?>? peConnectionName,

  /// Properties of Connection state request.
  final pulumi.Input<ConnectionStateRequestBodyProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'migrateProjectName': migrateProjectName,
      'peConnectionName': ?peConnectionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionStateRequestBodyProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      migrateProjectName: pulumi.decodeInput(
        map['migrateProjectName'],
        pulumi.decodeString,
      ),
      peConnectionName: pulumi.decodeOptionalInput(
        map['peConnectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConnectionStateRequestBodyProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
