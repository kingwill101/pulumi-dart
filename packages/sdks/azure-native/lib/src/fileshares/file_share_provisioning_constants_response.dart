// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Constants used for calculating recommended values of file share provisioning properties.
class const FileShareProvisioningConstantsResponse({
  /// Base IO per second.
  required final pulumi.Input<int> baseIOPerSec,

  /// Base throughput in MiB per second.
  required final pulumi.Input<int> baseThroughputMiBPerSec,

  /// Scalar IO per second.
  required final pulumi.Input<double> scalarIOPerSec,

  /// Scalar throughput in MiB per second.
  required final pulumi.Input<double> scalarThroughputMiBPerSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseIOPerSec': baseIOPerSec,
      'baseThroughputMiBPerSec': baseThroughputMiBPerSec,
      'scalarIOPerSec': scalarIOPerSec,
      'scalarThroughputMiBPerSec': scalarThroughputMiBPerSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseIOPerSec: pulumi.decodeInput(map['baseIOPerSec'], pulumi.decodeInt),
      baseThroughputMiBPerSec: pulumi.decodeInput(
        map['baseThroughputMiBPerSec'],
        pulumi.decodeInt,
      ),
      scalarIOPerSec: pulumi.decodeInput(
        map['scalarIOPerSec'],
        pulumi.decodeNumber,
      ),
      scalarThroughputMiBPerSec: pulumi.decodeInput(
        map['scalarThroughputMiBPerSec'],
        pulumi.decodeNumber,
      ),
    );
  }
}
