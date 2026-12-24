// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstantSnapshotResourceStatusResponseComputeBeta({
  /// The storage size of this instant snapshot.
  required final pulumi.Input<String> storageSizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageSizeBytes': storageSizeBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageSizeBytes: pulumi.decodeInput(
        map['storageSizeBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
