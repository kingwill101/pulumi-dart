// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_response.dart';

/// An output object, containing all information associated with the named output. All outputs are contained under a streaming job.
class const OutputResponse({
  /// Describes the data source that output will be written to. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// Describes conditions applicable to the Input, Output, or the job overall, that warrant customer attention.
  required final pulumi.Input<DiagnosticsResponse> diagnostics,

  /// The current entity tag for the output. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  required final pulumi.Input<String> etag,

  /// Resource Id
  required final pulumi.Input<String> id,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// The size window to constrain a Stream Analytics output to.
  final pulumi.Input<int?>? sizeWindow,

  /// The time frame for filtering Stream Analytics job outputs.
  final pulumi.Input<String?>? timeWindow,

  /// Resource type
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasource': ?datasource,
      'diagnostics':
          pulumi.Input.mapInputValue<DiagnosticsResponse, Map<String, dynamic>>(
            diagnostics,
            (value) => value.toMap(),
          ),
      'etag': etag,
      'id': id,
      'name': ?name,
      'serialization': ?serialization,
      'sizeWindow': ?sizeWindow,
      'timeWindow': ?timeWindow,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
      diagnostics: pulumi.decodeObjectInput(
        map['diagnostics'],
        DiagnosticsResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serialization: pulumi.decodeOptionalInput(
        map['serialization'],
        (value) => value,
      ),
      sizeWindow: pulumi.decodeOptionalInput(
        map['sizeWindow'],
        pulumi.decodeInt,
      ),
      timeWindow: pulumi.decodeOptionalInput(
        map['timeWindow'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
