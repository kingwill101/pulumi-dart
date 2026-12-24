// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_part_metadata.dart';
import 'dashboard_parts_position.dart';

/// A dashboard part.
class const DashboardParts({
  /// The dashboard's part metadata.
  final pulumi.Input<DashboardPartMetadata?>? metadata,

  /// The dashboard's part position.
  required final pulumi.Input<DashboardPartsPosition> position,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardPartMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'position':
          pulumi.Input.mapInputValue<
            DashboardPartsPosition,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        DashboardPartMetadata.fromMap,
      ),
      position: pulumi.decodeObjectInput(
        map['position'],
        DashboardPartsPosition.fromMap,
      ),
    );
  }
}
