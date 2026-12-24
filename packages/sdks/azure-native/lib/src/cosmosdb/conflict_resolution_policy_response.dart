// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The conflict resolution policy for the container.
class ConflictResolutionPolicyResponse {
  /// The conflict resolution path in the case of LastWriterWins mode.
  final pulumi.Input<String?>? conflictResolutionPath;

  /// The procedure to resolve conflicts in the case of custom mode.
  final pulumi.Input<String?>? conflictResolutionProcedure;

  /// Indicates the conflict resolution mode.
  final pulumi.Input<String?>? mode;

  /// Creates a new [ConflictResolutionPolicyResponse].
  /// [conflictResolutionPath] The conflict resolution path in the case of LastWriterWins mode.
  /// [conflictResolutionProcedure] The procedure to resolve conflicts in the case of custom mode.
  /// [mode] Indicates the conflict resolution mode.
  new({
    this.conflictResolutionPath,
    this.conflictResolutionProcedure,
    pulumi.Input<String?>? mode,
  }) : mode = mode ?? pulumi.Input.fromValue('LastWriterWins');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conflictResolutionPath': ?conflictResolutionPath,
      'conflictResolutionProcedure': ?conflictResolutionProcedure,
      'mode': ?mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conflictResolutionPath: pulumi.decodeOptionalInput(
        map['conflictResolutionPath'],
        pulumi.decodeString,
      ),
      conflictResolutionProcedure: pulumi.decodeOptionalInput(
        map['conflictResolutionProcedure'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
