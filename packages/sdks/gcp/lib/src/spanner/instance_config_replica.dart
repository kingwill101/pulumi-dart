// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceConfigReplica({
  /// If true, this location is designated as the default leader location where
  /// leader replicas are placed.
  final pulumi.Input<bool?>? defaultLeaderLocation,

  /// The location of the serving resources, e.g. "us-central1".
  final pulumi.Input<String?>? location,

  /// Indicates the type of replica.  See the [replica types
  /// documentation](https://cloud.google.com/spanner/docs/replication#replica_types)
  /// for more details.
  /// Possible values are: `READ_WRITE`, `READ_ONLY`, `WITNESS`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLeaderLocation': ?defaultLeaderLocation,
      'location': ?location,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLeaderLocation: pulumi.decodeOptionalInput(
        map['defaultLeaderLocation'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
