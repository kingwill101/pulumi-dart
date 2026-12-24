// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeDataProtectionReplication({
  /// The endpoint type, default value is `dst` for destination.
  final pulumi.Input<String?>? endpointType,

  /// Location of the primary volume. Changing this forces a new resource to be created.
  required final pulumi.Input<String> remoteVolumeLocation,

  /// Resource ID of the primary volume.
  required final pulumi.Input<String> remoteVolumeResourceId,

  /// Replication frequency, supported values are '10minutes', 'hourly', 'daily', values are case sensitive.
  ///
  /// A full example of the `dataProtectionReplication` attribute can be found in the `./examples/netapp/volume_crr` directory within the GitHub Repository
  ///
  /// &gt; **Note:** Each destination volume can have only one `dataProtectionReplication` block configured. However, a source volume can have up to 2 destination volumes replicating from it (fan-out deployment). For more information on fan-out replication topologies, see [Understand data protection in Azure NetApp Files](https://learn.microsoft.com/azure/azure-netapp-files/data-protection-disaster-recovery-options#supported-replication-topologies).
  ///
  /// &gt; **Note:** For cross-zone replication (when `remoteVolumeLocation` is the same as the volume's `location`), both the source and destination volumes must have a `zone` assigned. For a complete example of cross-zone-region replication with fan-out deployment, see the `./examples/netapp/cross_zone_region_replication` directory within the GitHub Repository. For more information, see [Manage cross-zone-region replication for Azure NetApp Files](https://learn.microsoft.com/azure/azure-netapp-files/cross-zone-region-replication-configure).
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
