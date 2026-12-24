// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Local persistent volume endpoint properties
class const DataflowEndpointLocalStorageResponse({
  /// Persistent volume claim name.
  required final pulumi.Input<String> persistentVolumeClaimRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'persistentVolumeClaimRef': persistentVolumeClaimRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistentVolumeClaimRef: pulumi.decodeInput(
        map['persistentVolumeClaimRef'],
        pulumi.decodeString,
      ),
    );
  }
}
