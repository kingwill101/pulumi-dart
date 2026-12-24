// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A transformation object, containing all information associated with the named transformation. All transformations are contained under a streaming job.
class TransformationResponse {
  /// The current entity tag for the transformation. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  final pulumi.Input<String> etag;

  /// Resource Id
  final pulumi.Input<String> id;

  /// Resource name
  final pulumi.Input<String?>? name;

  /// Specifies the query that will be run in the streaming job. You can learn more about the Stream Analytics Query Language (SAQL) here: https://msdn.microsoft.com/library/azure/dn834998 . Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<String?>? query;

  /// Specifies the number of streaming units that the streaming job uses.
  final pulumi.Input<int?>? streamingUnits;

  /// Resource type
  final pulumi.Input<String> type;

  /// Specifies the valid streaming units a streaming job can scale to.
  final pulumi.Input<List<int>?>? validStreamingUnits;

  /// Creates a new [TransformationResponse].
  /// [etag] The current entity tag for the transformation. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  /// [id] Resource Id
  /// [name] Resource name
  /// [query] Specifies the query that will be run in the streaming job. You can learn more about the Stream Analytics Query Language (SAQL) here: https://msdn.microsoft.com/library/azure/dn834998 . Required on PUT (CreateOrReplace) requests.
  /// [streamingUnits] Specifies the number of streaming units that the streaming job uses.
  /// [type] Resource type
  /// [validStreamingUnits] Specifies the valid streaming units a streaming job can scale to.
  new({
    required this.etag,
    required this.id,
    this.name,
    this.query,
    pulumi.Input<int?>? streamingUnits,
    required this.type,
    this.validStreamingUnits,
  }) : streamingUnits = streamingUnits ?? pulumi.Input.fromValue(3);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': id,
      'name': ?name,
      'query': ?query,
      'streamingUnits': ?streamingUnits,
      'type': type,
      'validStreamingUnits': ?validStreamingUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      streamingUnits: pulumi.decodeOptionalInput(
        map['streamingUnits'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      validStreamingUnits: pulumi.decodeOptionalInput(
        map['validStreamingUnits'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
