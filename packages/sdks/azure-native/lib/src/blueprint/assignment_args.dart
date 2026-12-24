// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_lock_settings.dart';
import 'managed_service_identity.dart';
import 'parameter_value.dart';
import 'resource_group_value.dart';

/// {@template pulumi_blueprint_assignment_args_doc}
/// The set of arguments for Assignment.
/// {@endtemplate}
/// {@macro pulumi_blueprint_assignment_args_doc}
class const AssignmentArgs({
  /// Name of the blueprint assignment.
  final pulumi.Input<String?>? assignmentName,

  /// ID of the published version of a blueprint definition.
  final pulumi.Input<String?>? blueprintId,

  /// Multi-line explain this resource.
  final pulumi.Input<String?>? description,

  /// One-liner string explain this resource.
  final pulumi.Input<String?>? displayName,

  /// Managed identity for this blueprint assignment.
  required final pulumi.Input<ManagedServiceIdentity> identity,

  /// The location of this blueprint assignment.
  final pulumi.Input<String?>? location,

  /// Defines how resources deployed by a blueprint assignment are locked.
  final pulumi.Input<AssignmentLockSettings?>? locks,

  /// Blueprint assignment parameter values.
  required final pulumi.Input<Map<String, ParameterValue>> parameters,

  /// Names and locations of resource group placeholders.
  required final pulumi.Input<Map<String, ResourceGroupValue>> resourceGroups,

  /// The scope of the resource. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroup}'), subscription (format: '/subscriptions/{subscriptionId}').
  required final pulumi.Input<String> resourceScope,

  /// The target subscription scope of the blueprint assignment (format: '/subscriptions/{subscriptionId}'). For management group level assignments, the property is required.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentName': ?assignmentName,
      'blueprintId': ?blueprintId,
      'description': ?description,
      'displayName': ?displayName,
      'identity':
          pulumi.Input.mapInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'locks':
          ?pulumi.Input.mapOptionalInputValue<
            AssignmentLockSettings,
            Map<String, dynamic>
          >(locks, (value) => value.toMap()),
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
      'resourceGroups':
          pulumi.Input.mapInputValue<
            Map<String, ResourceGroupValue>,
            Map<String, Map<String, dynamic>>
          >(
            resourceGroups,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ResourceGroupValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceScope': resourceScope,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentName: pulumi.decodeOptionalInput(
        map['assignmentName'],
        pulumi.decodeString,
      ),
      blueprintId: pulumi.decodeOptionalInput(
        map['blueprintId'],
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
      identity: pulumi.decodeObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locks: pulumi.decodeOptionalObjectInput(
        map['locks'],
        AssignmentLockSettings.fromMap,
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(value, ParameterValue.fromMap),
      ),
      resourceGroups: pulumi.decodeInput(
        map['resourceGroups'],
        (value) => pulumi.decodeObjectMap(value, ResourceGroupValue.fromMap),
      ),
      resourceScope: pulumi.decodeInput(
        map['resourceScope'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
