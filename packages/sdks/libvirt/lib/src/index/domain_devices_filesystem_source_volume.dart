// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemSourceVolume({
  /// Defines the pool from which the volume of the filesystem is sourced.
  required final pulumi.Input<String> pool,

  /// Indicates the specific volume name sourced for the filesystem.
  required final pulumi.Input<String> volume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pool': pool, 'volume': volume};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pool: pulumi.decodeInput(map['pool'], pulumi.decodeString),
      volume: pulumi.decodeInput(map['volume'], pulumi.decodeString),
    );
  }
}
