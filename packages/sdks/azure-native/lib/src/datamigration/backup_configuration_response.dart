// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_location_response.dart';
import 'target_location_response.dart';

/// Backup Configuration
class const BackupConfigurationResponse({
  /// Source location of backups.
  final pulumi.Input<SourceLocationResponse?>? sourceLocation,

  /// Target location for copying backups.
  final pulumi.Input<TargetLocationResponse?>? targetLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceLocation':
          ?pulumi.Input.mapOptionalInputValue<
            SourceLocationResponse,
            Map<String, dynamic>
          >(sourceLocation, (value) => value.toMap()),
      'targetLocation':
          ?pulumi.Input.mapOptionalInputValue<
            TargetLocationResponse,
            Map<String, dynamic>
          >(targetLocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceLocation: pulumi.decodeOptionalObjectInput(
        map['sourceLocation'],
        SourceLocationResponse.fromMap,
      ),
      targetLocation: pulumi.decodeOptionalObjectInput(
        map['targetLocation'],
        TargetLocationResponse.fromMap,
      ),
    );
  }
}
