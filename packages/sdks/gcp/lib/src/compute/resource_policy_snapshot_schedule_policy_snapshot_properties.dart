// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourcePolicySnapshotSchedulePolicySnapshotProperties({
  /// Creates the new snapshot in the snapshot chain labeled with the
  /// specified name. The chain name must be 1-63 characters long and comply
  /// with RFC1035.
  final pulumi.Input<String?>? chainName,

  /// Whether to perform a 'guest aware' snapshot.
  final pulumi.Input<bool?>? guestFlush,

  /// A set of key-value pairs.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Cloud Storage bucket location to store the auto snapshot
  /// (regional or multi-regional)
  final pulumi.Input<String?>? storageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chainName': ?chainName,
      'guestFlush': ?guestFlush,
      'labels': ?labels,
      'storageLocations': ?storageLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chainName: pulumi.decodeOptionalInput(
        map['chainName'],
        pulumi.decodeString,
      ),
      guestFlush: pulumi.decodeOptionalInput(
        map['guestFlush'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storageLocations: pulumi.decodeOptionalInput(
        map['storageLocations'],
        pulumi.decodeString,
      ),
    );
  }
}
