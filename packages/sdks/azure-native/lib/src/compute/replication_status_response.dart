// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regional_replication_status_response.dart';

/// This is the replication status of the gallery image version.
class const ReplicationStatusResponse({
  /// This is the aggregated replication status based on all the regional replication status flags.
  required final pulumi.Input<String> aggregatedState,

  /// This is a summary of replication status for each region.
  required final pulumi.Input<List<RegionalReplicationStatusResponse>> summary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregatedState': aggregatedState,
      'summary':
          pulumi.Input.mapInputValue<
            List<RegionalReplicationStatusResponse>,
            List<Map<String, dynamic>>
          >(
            summary,
            (value) =>
                pulumi.Input.encodeList<
                  RegionalReplicationStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregatedState: pulumi.decodeInput(
        map['aggregatedState'],
        pulumi.decodeString,
      ),
      summary: pulumi.decodeInput(
        map['summary'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionalReplicationStatusResponse.fromMap,
        ),
      ),
    );
  }
}
