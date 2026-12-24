// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ag_replica_response.dart';

/// Availability group configuration.
class const AgConfigurationResponse({
  /// Replica configurations.
  final pulumi.Input<List<AgReplicaResponse>?>? replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgReplicaResponse>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  AgReplicaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(value, AgReplicaResponse.fromMap),
      ),
    );
  }
}
