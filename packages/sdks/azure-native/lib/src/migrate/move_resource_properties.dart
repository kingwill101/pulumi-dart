// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'move_resource_dependency_override.dart';

/// Defines the move resource properties.
class const MoveResourceProperties({
  /// Gets or sets the move resource dependencies overrides.
  final pulumi.Input<List<MoveResourceDependencyOverride>?>? dependsOnOverrides,

  /// Gets or sets the existing target ARM Id of the resource.
  final pulumi.Input<String?>? existingTargetId,

  /// Gets or sets the resource settings.
  final pulumi.Input<dynamic>? resourceSettings,

  /// Gets or sets the Source ARM Id of the resource.
  required final pulumi.Input<String> sourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOnOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<MoveResourceDependencyOverride>,
            List<Map<String, dynamic>>
          >(
            dependsOnOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  MoveResourceDependencyOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'existingTargetId': ?existingTargetId,
      'resourceSettings': ?resourceSettings,
      'sourceId': sourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOnOverrides: pulumi.decodeOptionalInput(
        map['dependsOnOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          MoveResourceDependencyOverride.fromMap,
        ),
      ),
      existingTargetId: pulumi.decodeOptionalInput(
        map['existingTargetId'],
        pulumi.decodeString,
      ),
      resourceSettings: pulumi.decodeOptionalInput(
        map['resourceSettings'],
        (value) => value,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
    );
  }
}
