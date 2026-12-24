// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_record_set_response_dns_v1beta2.dart';

/// Result data returned by getChange.
class const GetChangeDnsV1beta2Result({
  /// Which ResourceRecordSets to add?
  final List<ResourceRecordSetResponseDnsV1beta2>? additions,

  /// Which ResourceRecordSets to remove? Must match existing data exactly.
  final List<ResourceRecordSetResponseDnsV1beta2>? deletions,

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
            ResourceRecordSetResponseDnsV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletions': ?switch (deletions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceRecordSetResponseDnsV1beta2,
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
        (value) => pulumi.decodeObjectList(
          value,
          ResourceRecordSetResponseDnsV1beta2.fromMap,
        ),
      ),
      deletions: pulumi.decodeOptional(
        map['deletions'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceRecordSetResponseDnsV1beta2.fromMap,
        ),
      ),
      isServing: pulumi.decodeOptional(map['isServing'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
