// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicaInfoResponse({
  /// If true, this location is designated as the default leader location where leader replicas are placed. See the [region types documentation](https://cloud.google.com/spanner/docs/instances#region_types) for more details.
  required final pulumi.Input<bool> defaultLeaderLocation,

  /// The location of the serving resources, e.g. "us-central1".
  required final pulumi.Input<String> location,

  /// The type of replica.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLeaderLocation': defaultLeaderLocation,
      'location': location,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLeaderLocation: pulumi.decodeInput(
        map['defaultLeaderLocation'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
