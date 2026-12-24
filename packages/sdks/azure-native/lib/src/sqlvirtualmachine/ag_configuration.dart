// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ag_replica.dart';

/// Availability group configuration.
class const AgConfiguration({
  /// Replica configurations.
  final pulumi.Input<List<AgReplica>?>? replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) => pulumi.Input.encodeList<AgReplica, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(value, AgReplica.fromMap),
      ),
    );
  }
}
