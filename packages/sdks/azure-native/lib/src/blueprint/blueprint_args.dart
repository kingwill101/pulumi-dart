// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_definition.dart';
import 'resource_group_definition.dart';

/// {@template pulumi_blueprint_blueprint_args_doc}
/// The set of arguments for Blueprint.
/// {@endtemplate}
/// {@macro pulumi_blueprint_blueprint_args_doc}
class const BlueprintArgs({
  /// Name of the blueprint definition.
  final pulumi.Input<String?>? blueprintName,

  /// Multi-line explain this resource.
  final pulumi.Input<String?>? description,

  /// One-liner string explain this resource.
  final pulumi.Input<String?>? displayName,

  /// Parameters required by this blueprint definition.
  final pulumi.Input<Map<String, ParameterDefinition>?>? parameters,

  /// Resource group placeholders defined by this blueprint definition.
  final pulumi.Input<Map<String, ResourceGroupDefinition>?>? resourceGroups,

  /// The scope of the resource. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroup}'), subscription (format: '/subscriptions/{subscriptionId}').
  required final pulumi.Input<String> resourceScope,

  /// The scope where this blueprint definition can be assigned.
  required final pulumi.Input<dynamic> targetScope,

  /// Published versions of this blueprint definition.
  final pulumi.Input<dynamic>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueprintName': ?blueprintName,
      'description': ?description,
      'displayName': ?displayName,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterDefinition>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroups':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ResourceGroupDefinition>,
            Map<String, Map<String, dynamic>>
          >(
            resourceGroups,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ResourceGroupDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceScope': resourceScope,
      'targetScope': targetScope,
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueprintName: pulumi.decodeOptionalInput(
        map['blueprintName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(value, ParameterDefinition.fromMap),
      ),
      resourceGroups: pulumi.decodeOptionalInput(
        map['resourceGroups'],
        (value) =>
            pulumi.decodeObjectMap(value, ResourceGroupDefinition.fromMap),
      ),
      resourceScope: pulumi.decodeInput(
        map['resourceScope'],
        pulumi.decodeString,
      ),
      targetScope: pulumi.decodeInput(map['targetScope'], (value) => value),
      versions: pulumi.decodeOptionalInput(map['versions'], (value) => value),
    );
  }
}
