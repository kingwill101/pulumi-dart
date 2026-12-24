// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specified snapshot properties for scheduled snapshots created by this policy.
class const ResourcePolicySnapshotSchedulePolicySnapshotPropertiesComputeBeta({
  /// Chain name that the snapshot is created in.
  final pulumi.Input<String?>? chainName,

  /// Indication to perform a 'guest aware' snapshot.
  final pulumi.Input<bool?>? guestFlush,

  /// Labels to apply to scheduled snapshots. These can be later modified by the setLabels method. Label values may be empty.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Cloud Storage bucket storage location of the auto snapshot (regional or multi-regional).
  final pulumi.Input<List<String>?>? storageLocations,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
