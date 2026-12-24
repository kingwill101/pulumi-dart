// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResourcePolicySnapshotSchedulePolicySnapshotProperty({
  /// Creates the new snapshot in the snapshot chain labeled with the
  /// specified name. The chain name must be 1-63 characters long and comply
  /// with RFC1035.
  required final pulumi.Input<String> chainName,

  /// Whether to perform a 'guest aware' snapshot.
  required final pulumi.Input<bool> guestFlush,

  /// A set of key-value pairs.
  required final pulumi.Input<Map<String, String>> labels,

  /// Cloud Storage bucket location to store the auto snapshot
  /// (regional or multi-regional)
  required final pulumi.Input<List<String>> storageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chainName': chainName,
      'guestFlush': guestFlush,
      'labels': labels,
      'storageLocations': storageLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chainName: pulumi.decodeInput(map['chainName'], pulumi.decodeString),
      guestFlush: pulumi.decodeInput(map['guestFlush'], pulumi.decodeBool),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storageLocations: pulumi.decodeInput(
        map['storageLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
