// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'move_resource_dependency_override_response.dart';
import 'move_resource_dependency_response.dart';
import 'move_resource_properties_response_errors.dart';
import 'move_resource_properties_response_move_status.dart';

/// Defines the move resource properties.
class const MoveResourcePropertiesResponse({
  /// Gets or sets the move resource dependencies.
  required final pulumi.Input<List<MoveResourceDependencyResponse>> dependsOn,

  /// Gets or sets the move resource dependencies overrides.
  final pulumi.Input<List<MoveResourceDependencyOverrideResponse>?>?
  dependsOnOverrides,

  /// Defines the move resource errors.
  required final pulumi.Input<MoveResourcePropertiesResponseErrors> errors,

  /// Gets or sets the existing target ARM Id of the resource.
  final pulumi.Input<String?>? existingTargetId,

  /// Gets a value indicating whether the resolve action is required over the move collection.
  required final pulumi.Input<bool> isResolveRequired,

  /// Defines the move resource status.
  required final pulumi.Input<MoveResourcePropertiesResponseMoveStatus>
  moveStatus,

  /// Defines the provisioning states.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the resource settings.
  final pulumi.Input<dynamic>? resourceSettings,

  /// Gets or sets the Source ARM Id of the resource.
  required final pulumi.Input<String> sourceId,

  /// Gets or sets the source resource settings.
  required final pulumi.Input<dynamic> sourceResourceSettings,

  /// Gets or sets the Target ARM Id of the resource.
  required final pulumi.Input<String> targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOn':
          pulumi.Input.mapInputValue<
            List<MoveResourceDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  MoveResourceDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dependsOnOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<MoveResourceDependencyOverrideResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOnOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  MoveResourceDependencyOverrideResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'errors':
          pulumi.Input.mapInputValue<
            MoveResourcePropertiesResponseErrors,
            Map<String, dynamic>
          >(errors, (value) => value.toMap()),
      'existingTargetId': ?existingTargetId,
      'isResolveRequired': isResolveRequired,
      'moveStatus':
          pulumi.Input.mapInputValue<
            MoveResourcePropertiesResponseMoveStatus,
            Map<String, dynamic>
          >(moveStatus, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'resourceSettings': ?resourceSettings,
      'sourceId': sourceId,
      'sourceResourceSettings': sourceResourceSettings,
      'targetId': targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOn: pulumi.decodeInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(
          value,
          MoveResourceDependencyResponse.fromMap,
        ),
      ),
      dependsOnOverrides: pulumi.decodeOptionalInput(
        map['dependsOnOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          MoveResourceDependencyOverrideResponse.fromMap,
        ),
      ),
      errors: pulumi.decodeObjectInput(
        map['errors'],
        MoveResourcePropertiesResponseErrors.fromMap,
      ),
      existingTargetId: pulumi.decodeOptionalInput(
        map['existingTargetId'],
        pulumi.decodeString,
      ),
      isResolveRequired: pulumi.decodeInput(
        map['isResolveRequired'],
        pulumi.decodeBool,
      ),
      moveStatus: pulumi.decodeObjectInput(
        map['moveStatus'],
        MoveResourcePropertiesResponseMoveStatus.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceSettings: pulumi.decodeOptionalInput(
        map['resourceSettings'],
        (value) => value,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      sourceResourceSettings: pulumi.decodeInput(
        map['sourceResourceSettings'],
        (value) => value,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}
