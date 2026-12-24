// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_lock_settings_response.dart';
import 'assignment_status_response.dart';
import 'managed_service_identity_response.dart';
import 'parameter_value_response.dart';
import 'resource_group_value_response.dart';

/// Result data returned by getAssignment.
class const GetAssignmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ID of the published version of a blueprint definition.
  final String? blueprintId,

  /// Multi-line explain this resource.
  final String? description,

  /// One-liner string explain this resource.
  final String? displayName,

  /// String Id used to locate any resource on Azure.
  final String? id,

  /// Managed identity for this blueprint assignment.
  final ManagedServiceIdentityResponse? identity,

  /// The location of this blueprint assignment.
  final String? location,

  /// Defines how resources deployed by a blueprint assignment are locked.
  final AssignmentLockSettingsResponse? locks,

  /// Name of this resource.
  final String? name,

  /// Blueprint assignment parameter values.
  final Map<String, ParameterValueResponse>? parameters,

  /// State of the blueprint assignment.
  final String? provisioningState,

  /// Names and locations of resource group placeholders.
  final Map<String, ResourceGroupValueResponse>? resourceGroups,

  /// The target subscription scope of the blueprint assignment (format: '/subscriptions/{subscriptionId}'). For management group level assignments, the property is required.
  final String? scope,

  /// Status of blueprint assignment. This field is readonly.
  final AssignmentStatusResponse? status,

  /// Type of this resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'blueprintId': ?blueprintId,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'locks': ?locks?.toMap(),
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ParameterValueResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'resourceGroups': ?switch (resourceGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ResourceGroupValueResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scope': ?scope,
      'status': ?status?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      blueprintId: pulumi.decodeOptional(
        map['blueprintId'],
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
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      locks: pulumi.decodeNullableObject(
        map['locks'],
        AssignmentLockSettingsResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterValueResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGroups: pulumi.decodeOptional(
        map['resourceGroups'],
        (value) =>
            pulumi.decodeObjectMap(value, ResourceGroupValueResponse.fromMap),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        AssignmentStatusResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
