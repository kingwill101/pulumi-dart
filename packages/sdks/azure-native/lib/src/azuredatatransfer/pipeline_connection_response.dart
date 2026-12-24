// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_connection_response_properties.dart';
import 'system_data_response.dart';

/// Connection body inside a pipeline
class const PipelineConnectionResponse({
  /// Connection etag inside pipeline
  required final pulumi.Input<String> etag,

  /// Connection id inside pipeline
  required final pulumi.Input<String> id,

  /// Connection location inside pipeline
  required final pulumi.Input<String> location,

  /// Connection name inside pipeline
  required final pulumi.Input<String> name,

  /// Connection properties inside pipeline
  final pulumi.Input<PipelineConnectionResponseProperties?>? properties,

  /// Metadata pertaining to creation and last modification of the resource.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Connection type inside pipeline
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': id,
      'location': location,
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineConnectionResponseProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        PipelineConnectionResponseProperties.fromMap,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
