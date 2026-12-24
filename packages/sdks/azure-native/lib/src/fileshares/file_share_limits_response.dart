// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// File share-related limits in the specified subscription/location.
class const FileShareLimitsResponse({
  /// The maximum number of private endpoint connections allowed for a file share.
  required final pulumi.Input<int> maxFileSharePrivateEndpointConnections,

  /// The maximum number of snapshots allowed per file share.
  required final pulumi.Input<int> maxFileShareSnapshots,

  /// The maximum number of subnets that can be associated with a file share.
  required final pulumi.Input<int> maxFileShareSubnets,

  /// The maximum number of file shares that can be created.
  required final pulumi.Input<int> maxFileShares,

  /// The maximum provisioned IOPS (Input/Output Operations Per Second) for a file share.
  required final pulumi.Input<int> maxProvisionedIOPerSec,

  /// The maximum provisioned storage in GiB for a file share.
  required final pulumi.Input<int> maxProvisionedStorageGiB,

  /// The maximum provisioned throughput in MiB/s for a file share.
  required final pulumi.Input<int> maxProvisionedThroughputMiBPerSec,

  /// The minimum provisioned IOPS (Input/Output Operations Per Second) for a file share.
  required final pulumi.Input<int> minProvisionedIOPerSec,

  /// The minimum provisioned storage in GiB for a file share.
  required final pulumi.Input<int> minProvisionedStorageGiB,

  /// The minimum provisioned throughput in MiB/s for a file share.
  required final pulumi.Input<int> minProvisionedThroughputMiBPerSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxFileSharePrivateEndpointConnections':
          maxFileSharePrivateEndpointConnections,
      'maxFileShareSnapshots': maxFileShareSnapshots,
      'maxFileShareSubnets': maxFileShareSubnets,
      'maxFileShares': maxFileShares,
      'maxProvisionedIOPerSec': maxProvisionedIOPerSec,
      'maxProvisionedStorageGiB': maxProvisionedStorageGiB,
      'maxProvisionedThroughputMiBPerSec': maxProvisionedThroughputMiBPerSec,
      'minProvisionedIOPerSec': minProvisionedIOPerSec,
      'minProvisionedStorageGiB': minProvisionedStorageGiB,
      'minProvisionedThroughputMiBPerSec': minProvisionedThroughputMiBPerSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxFileSharePrivateEndpointConnections: pulumi.decodeInput(
        map['maxFileSharePrivateEndpointConnections'],
        pulumi.decodeInt,
      ),
      maxFileShareSnapshots: pulumi.decodeInput(
        map['maxFileShareSnapshots'],
        pulumi.decodeInt,
      ),
      maxFileShareSubnets: pulumi.decodeInput(
        map['maxFileShareSubnets'],
        pulumi.decodeInt,
      ),
      maxFileShares: pulumi.decodeInput(map['maxFileShares'], pulumi.decodeInt),
      maxProvisionedIOPerSec: pulumi.decodeInput(
        map['maxProvisionedIOPerSec'],
        pulumi.decodeInt,
      ),
      maxProvisionedStorageGiB: pulumi.decodeInput(
        map['maxProvisionedStorageGiB'],
        pulumi.decodeInt,
      ),
      maxProvisionedThroughputMiBPerSec: pulumi.decodeInput(
        map['maxProvisionedThroughputMiBPerSec'],
        pulumi.decodeInt,
      ),
      minProvisionedIOPerSec: pulumi.decodeInput(
        map['minProvisionedIOPerSec'],
        pulumi.decodeInt,
      ),
      minProvisionedStorageGiB: pulumi.decodeInput(
        map['minProvisionedStorageGiB'],
        pulumi.decodeInt,
      ),
      minProvisionedThroughputMiBPerSec: pulumi.decodeInput(
        map['minProvisionedThroughputMiBPerSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
