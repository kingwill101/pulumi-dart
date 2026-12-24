// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionInstantSnapshotResourceStatus({
  /// (Output)
  /// The size of the storage used by the instant snapshot.
  final pulumi.Input<int?>? storageSizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageSizeBytes': ?storageSizeBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageSizeBytes: pulumi.decodeOptionalInput(
        map['storageSizeBytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
