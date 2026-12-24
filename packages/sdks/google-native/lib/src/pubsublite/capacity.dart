// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The throughput capacity configuration for each partition.
class const Capacity({
  /// Publish throughput capacity per partition in MiB/s. Must be &gt;= 4 and &lt;= 16.
  final pulumi.Input<int?>? publishMibPerSec,

  /// Subscribe throughput capacity per partition in MiB/s. Must be &gt;= 4 and &lt;= 32.
  final pulumi.Input<int?>? subscribeMibPerSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publishMibPerSec': ?publishMibPerSec,
      'subscribeMibPerSec': ?subscribeMibPerSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publishMibPerSec: pulumi.decodeOptionalInput(
        map['publishMibPerSec'],
        pulumi.decodeInt,
      ),
      subscribeMibPerSec: pulumi.decodeOptionalInput(
        map['subscribeMibPerSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
