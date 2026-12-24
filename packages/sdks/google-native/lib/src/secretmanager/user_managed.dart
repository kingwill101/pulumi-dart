// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replica.dart';

/// A replication policy that replicates the Secret payload into the locations specified in Secret.replication.user_managed.replicas
class const UserManaged({
  /// The list of Replicas for this Secret. Cannot be empty.
  required final pulumi.Input<List<Replica>> replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicas':
          pulumi.Input.mapInputValue<List<Replica>, List<Map<String, dynamic>>>(
            replicas,
            (value) => pulumi.Input.encodeList<Replica, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicas: pulumi.decodeInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(value, Replica.fromMap),
      ),
    );
  }
}
