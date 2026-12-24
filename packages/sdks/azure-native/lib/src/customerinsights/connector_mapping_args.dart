// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_mapping_properties.dart';
import 'entity_types.dart';

/// {@template pulumi_customerinsights_connector_mapping_args_doc}
/// The set of arguments for ConnectorMapping.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_connector_mapping_args_doc}
class const ConnectorMappingArgs({
  /// The name of the connector.
  required final pulumi.Input<String> connectorName,

  /// Type of connector.
  final pulumi.Input<dynamic>? connectorType,

  /// The description of the connector mapping.
  final pulumi.Input<String?>? description,

  /// Display name for the connector mapping.
  final pulumi.Input<String?>? displayName,

  /// Defines which entity type the file should map to.
  required final pulumi.Input<EntityTypes> entityType,

  /// The mapping entity name.
  required final pulumi.Input<String> entityTypeName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the connector mapping.
  final pulumi.Input<String?>? mappingName,

  /// The properties of the mapping.
  required final pulumi.Input<ConnectorMappingProperties> mappingProperties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorName': connectorName,
      'connectorType': ?connectorType,
      'description': ?description,
      'displayName': ?displayName,
      'entityType': pulumi.Input.mapInputValue<EntityTypes, String>(
        entityType,
        (value) => value.wireValue,
      ),
      'entityTypeName': entityTypeName,
      'hubName': hubName,
      'mappingName': ?mappingName,
      'mappingProperties':
          pulumi.Input.mapInputValue<
            ConnectorMappingProperties,
            Map<String, dynamic>
          >(mappingProperties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorName: pulumi.decodeInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      connectorType: pulumi.decodeOptionalInput(
        map['connectorType'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      entityType: pulumi.decodeEnumInput(
        map['entityType'],
        EntityTypes.fromValue,
      ),
      entityTypeName: pulumi.decodeInput(
        map['entityTypeName'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      mappingName: pulumi.decodeOptionalInput(
        map['mappingName'],
        pulumi.decodeString,
      ),
      mappingProperties: pulumi.decodeObjectInput(
        map['mappingProperties'],
        ConnectorMappingProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
