// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'move_resource_error_body_response.dart';

/// Defines the move collection errors.
class const MoveCollectionPropertiesResponseErrors({
  /// The move resource error body.
  final pulumi.Input<MoveResourceErrorBodyResponse?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MoveResourceErrorBodyResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MoveResourceErrorBodyResponse.fromMap,
      ),
    );
  }
}
