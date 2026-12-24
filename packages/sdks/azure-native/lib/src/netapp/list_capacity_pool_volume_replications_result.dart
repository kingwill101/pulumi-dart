// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_response.dart';

/// Result data returned by listCapacityPoolVolumeReplications.
class const ListCapacityPoolVolumeReplicationsResult({
  /// A list of replications
  final List<ReplicationResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ReplicationResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, ReplicationResponse.fromMap),
      ),
    );
  }
}
