// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_part_metadata_response.dart';
import 'dashboard_parts_position_response.dart';

/// A dashboard part.
class const DashboardPartsResponse({
  /// The dashboard's part metadata.
  final pulumi.Input<DashboardPartMetadataResponse?>? metadata,

  /// The dashboard's part position.
  required final pulumi.Input<DashboardPartsPositionResponse> position,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardPartMetadataResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'position':
          pulumi.Input.mapInputValue<
            DashboardPartsPositionResponse,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        DashboardPartMetadataResponse.fromMap,
      ),
      position: pulumi.decodeObjectInput(
        map['position'],
        DashboardPartsPositionResponse.fromMap,
      ),
    );
  }
}
