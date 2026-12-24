// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blueprint_status_response.dart';
import 'parameter_definition_response.dart';
import 'resource_group_definition_response.dart';

/// Result data returned by getBlueprint.
class const GetBlueprintResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Multi-line explain this resource.
  final String? description,

  /// One-liner string explain this resource.
  final String? displayName,

  /// String Id used to locate any resource on Azure.
  final String? id,

  /// Layout view of the blueprint definition for UI reference.
  final dynamic layout,

  /// Name of this resource.
  final String? name,

  /// Parameters required by this blueprint definition.
  final Map<String, ParameterDefinitionResponse>? parameters,

  /// Resource group placeholders defined by this blueprint definition.
  final Map<String, ResourceGroupDefinitionResponse>? resourceGroups,

  /// Status of the blueprint. This field is readonly.
  final BlueprintStatusResponse? status,

  /// The scope where this blueprint definition can be assigned.
  final String? targetScope,

  /// Type of this resource.
  final String? type,

  /// Published versions of this blueprint definition.
  final dynamic versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'layout': ?layout,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ParameterDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroups': ?switch (resourceGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ResourceGroupDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status?.toMap(),
      'targetScope': ?targetScope,
      'type': ?type,
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      layout: pulumi.decodeOptional(map['layout'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterDefinitionResponse.fromMap),
      ),
      resourceGroups: pulumi.decodeOptional(
        map['resourceGroups'],
        (value) => pulumi.decodeObjectMap(
          value,
          ResourceGroupDefinitionResponse.fromMap,
        ),
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        BlueprintStatusResponse.fromMap,
      ),
      targetScope: pulumi.decodeOptional(
        map['targetScope'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      versions: pulumi.decodeOptional(map['versions'], (value) => value),
    );
  }
}
