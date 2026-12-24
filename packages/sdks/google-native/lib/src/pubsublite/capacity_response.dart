// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The throughput capacity configuration for each partition.
class const CapacityResponse({
  /// Publish throughput capacity per partition in MiB/s. Must be &gt;= 4 and &lt;= 16.
  required final pulumi.Input<int> publishMibPerSec,

  /// Subscribe throughput capacity per partition in MiB/s. Must be &gt;= 4 and &lt;= 32.
  required final pulumi.Input<int> subscribeMibPerSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publishMibPerSec': publishMibPerSec,
      'subscribeMibPerSec': subscribeMibPerSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publishMibPerSec: pulumi.decodeInput(
        map['publishMibPerSec'],
        pulumi.decodeInt,
      ),
      subscribeMibPerSec: pulumi.decodeInput(
        map['subscribeMibPerSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
