// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_record_set_response.dart';

/// Result data returned by getChange.
class const GetChangeResult({
  /// Which ResourceRecordSets to add?
  final List<ResourceRecordSetResponse>? additions,

  /// Which ResourceRecordSets to remove? Must match existing data exactly.
  final List<ResourceRecordSetResponse>? deletions,

  /// If the DNS queries for the zone will be served.
  final bool? isServing,
  final String? kind,

  /// The time that this operation was started by the server (output only). This is in RFC3339 text format.
  final String? startTime,

  /// Status of the operation (output only). A status of "done" means that the request to update the authoritative servers has been sent, but the servers might not be updated yet.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additions': ?switch (additions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceRecordSetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletions': ?switch (deletions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceRecordSetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'isServing': ?isServing,
      'kind': ?kind,
      'startTime': ?startTime,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additions: pulumi.decodeOptional(
        map['additions'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceRecordSetResponse.fromMap),
      ),
      deletions: pulumi.decodeOptional(
        map['deletions'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceRecordSetResponse.fromMap),
      ),
      isServing: pulumi.decodeOptional(map['isServing'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
