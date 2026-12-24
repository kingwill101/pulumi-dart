// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BatchOperationsJobDeleteObject({
  /// enable flag to permanently delete object and all object versions if versioning is enabled on bucket.
  required final pulumi.Input<bool> permanentObjectDeletionEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permanentObjectDeletionEnabled': permanentObjectDeletionEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permanentObjectDeletionEnabled: pulumi.decodeInput(
        map['permanentObjectDeletionEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
