// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_location.dart';
import 'target_location.dart';

/// Backup Configuration
class const BackupConfiguration({
  /// Source location of backups.
  final pulumi.Input<SourceLocation?>? sourceLocation,

  /// Target location for copying backups.
  final pulumi.Input<TargetLocation?>? targetLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceLocation':
          ?pulumi.Input.mapOptionalInputValue<
            SourceLocation,
            Map<String, dynamic>
          >(sourceLocation, (value) => value.toMap()),
      'targetLocation':
          ?pulumi.Input.mapOptionalInputValue<
            TargetLocation,
            Map<String, dynamic>
          >(targetLocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceLocation: pulumi.decodeOptionalObjectInput(
        map['sourceLocation'],
        SourceLocation.fromMap,
      ),
      targetLocation: pulumi.decodeOptionalObjectInput(
        map['targetLocation'],
        TargetLocation.fromMap,
      ),
    );
  }
}
