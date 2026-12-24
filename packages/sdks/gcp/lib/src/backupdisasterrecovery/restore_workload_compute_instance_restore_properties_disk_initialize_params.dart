// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadComputeInstanceRestorePropertiesDiskInitializeParams({
  /// Optional. Specifies the disk name.
  final pulumi.Input<String?>? diskName,

  /// Optional. URL of the zone where the disk should be created.
  final pulumi.Input<List<String>?>? replicaZones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskName': ?diskName,
      'replicaZones': ?replicaZones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskName: pulumi.decodeOptionalInput(
        map['diskName'],
        pulumi.decodeString,
      ),
      replicaZones: pulumi.decodeOptionalInput(
        map['replicaZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
