// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Container properties
class const StorageContainerProperties({
  /// Storage store properties
  required final pulumi.Input<dynamic> storageStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageStore': storageStore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageStore: pulumi.decodeInput(map['storageStore'], (value) => value),
    );
  }
}
