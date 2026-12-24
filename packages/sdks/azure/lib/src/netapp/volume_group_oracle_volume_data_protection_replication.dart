// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeGroupOracleVolumeDataProtectionReplication({
  /// The endpoint type. Possible values are `dst` and `src`. Defaults to `dst`. Changing this forces a new Application Volume Group to be created and data will be lost.
  final pulumi.Input<String?>? endpointType,

  /// Location of the primary volume.
  required final pulumi.Input<String> remoteVolumeLocation,

  /// Resource ID of the primary volume. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> remoteVolumeResourceId,

  /// Replication frequency. Possible values are `10minutes`, `daily` and `hourly`. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> replicationFrequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointType': ?endpointType,
      'remoteVolumeLocation': remoteVolumeLocation,
      'remoteVolumeResourceId': remoteVolumeResourceId,
      'replicationFrequency': replicationFrequency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      remoteVolumeLocation: pulumi.decodeInput(
        map['remoteVolumeLocation'],
        pulumi.decodeString,
      ),
      remoteVolumeResourceId: pulumi.decodeInput(
        map['remoteVolumeResourceId'],
        pulumi.decodeString,
      ),
      replicationFrequency: pulumi.decodeInput(
        map['replicationFrequency'],
        pulumi.decodeString,
      ),
    );
  }
}
