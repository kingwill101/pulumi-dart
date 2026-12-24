// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compression_response.dart';
import 'diagnostics_response.dart';

/// The properties that are associated with an input containing reference data.
class const ReferenceInputPropertiesResponse({
  /// Describes how input data is compressed
  final pulumi.Input<CompressionResponse?>? compression,

  /// Describes an input data source that contains reference data. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// Describes conditions applicable to the Input, Output, or the job overall, that warrant customer attention.
  required final pulumi.Input<DiagnosticsResponse> diagnostics,

  /// The current entity tag for the input. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  required final pulumi.Input<String> etag,

  /// partitionKey Describes a key in the input data which is used for partitioning the input data
  final pulumi.Input<String?>? partitionKey,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// Indicates whether the input is a source of reference data or stream data. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Reference'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            CompressionResponse,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'datasource': ?datasource,
      'diagnostics':
          pulumi.Input.mapInputValue<DiagnosticsResponse, Map<String, dynamic>>(
            diagnostics,
            (value) => value.toMap(),
          ),
      'etag': etag,
      'partitionKey': ?partitionKey,
      'serialization': ?serialization,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        CompressionResponse.fromMap,
      ),
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
      diagnostics: pulumi.decodeObjectInput(
        map['diagnostics'],
        DiagnosticsResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeOptionalInput(
        map['serialization'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
