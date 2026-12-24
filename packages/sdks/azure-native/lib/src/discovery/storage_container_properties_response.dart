// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Container properties
class const StorageContainerPropertiesResponse({
  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Storage store properties
  required final pulumi.Input<dynamic> storageStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'storageStore': storageStore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageStore: pulumi.decodeInput(map['storageStore'], (value) => value),
    );
  }
}
