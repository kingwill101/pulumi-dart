// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specified snapshot properties for scheduled snapshots created by this policy.
class const ResourcePolicySnapshotSchedulePolicySnapshotPropertiesResponseComputeBeta({
  /// Chain name that the snapshot is created in.
  required final pulumi.Input<String> chainName,

  /// Indication to perform a 'guest aware' snapshot.
  required final pulumi.Input<bool> guestFlush,

  /// Labels to apply to scheduled snapshots. These can be later modified by the setLabels method. Label values may be empty.
  required final pulumi.Input<Map<String, String>> labels,

  /// Cloud Storage bucket storage location of the auto snapshot (regional or multi-regional).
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
