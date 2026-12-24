// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage mapping properties.
class const StorageClassificationMappingPropertiesResponse({
  /// Target storage object Id.
  final pulumi.Input<String?>? targetStorageClassificationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetStorageClassificationId': ?targetStorageClassificationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetStorageClassificationId: pulumi.decodeOptionalInput(
        map['targetStorageClassificationId'],
        pulumi.decodeString,
      ),
    );
  }
}
