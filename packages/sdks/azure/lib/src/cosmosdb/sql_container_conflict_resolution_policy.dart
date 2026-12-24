// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SqlContainerConflictResolutionPolicy({
  /// The conflict resolution path in the case of `LastWriterWins` mode.
  final pulumi.Input<String?>? conflictResolutionPath,

  /// The procedure to resolve conflicts in the case of `Custom` mode.
  final pulumi.Input<String?>? conflictResolutionProcedure,

  /// Indicates the conflict resolution mode. Possible values include: `LastWriterWins`, `Custom`.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conflictResolutionPath': ?conflictResolutionPath,
      'conflictResolutionProcedure': ?conflictResolutionProcedure,
      'mode': mode,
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
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
