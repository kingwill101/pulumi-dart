// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_response.dart';

/// Result data returned by getOutput.
class const GetOutputResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Describes the data source that output will be written to. Required on PUT (CreateOrReplace) requests.
  final dynamic datasource,

  /// Describes conditions applicable to the Input, Output, or the job overall, that warrant customer attention.
  final DiagnosticsResponse? diagnostics,

  /// The current entity tag for the output. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  final String? etag,

  /// Resource Id
  final String? id,

  /// Resource name
  final String? name,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final dynamic serialization,

  /// The size window to constrain a Stream Analytics output to.
  final int? sizeWindow,

  /// The time frame for filtering Stream Analytics job outputs.
  final String? timeWindow,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'datasource': ?datasource,
      'diagnostics': ?diagnostics?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'serialization': ?serialization,
      'sizeWindow': ?sizeWindow,
      'timeWindow': ?timeWindow,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      datasource: pulumi.decodeOptional(map['datasource'], (value) => value),
      diagnostics: pulumi.decodeNullableObject(
        map['diagnostics'],
        DiagnosticsResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serialization: pulumi.decodeOptional(
        map['serialization'],
        (value) => value,
      ),
      sizeWindow: pulumi.decodeOptional(map['sizeWindow'], pulumi.decodeInt),
      timeWindow: pulumi.decodeOptional(map['timeWindow'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
