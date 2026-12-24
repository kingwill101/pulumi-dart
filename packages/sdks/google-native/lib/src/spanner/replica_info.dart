// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replica_info_type.dart';

class const ReplicaInfo({
  /// If true, this location is designated as the default leader location where leader replicas are placed. See the [region types documentation](https://cloud.google.com/spanner/docs/instances#region_types) for more details.
  final pulumi.Input<bool?>? defaultLeaderLocation,

  /// The location of the serving resources, e.g. "us-central1".
  final pulumi.Input<String?>? location,

  /// The type of replica.
  final pulumi.Input<ReplicaInfoType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLeaderLocation': ?defaultLeaderLocation,
      'location': ?location,
      'type': ?pulumi.Input.mapOptionalInputValue<ReplicaInfoType, String>(
        type,
        (value) => value.wireValue,
      ),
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
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ReplicaInfoType.fromValue,
      ),
    );
  }
}
