// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of RWX StorageClass
class const RwxStorageClassTypePropertiesResponse({
  /// The backing storageclass used to create new storageclass
  required final pulumi.Input<String> backingStorageClassName,

  /// Type of a storage class
  /// Expected value is 'RWX'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backingStorageClassName': backingStorageClassName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backingStorageClassName: pulumi.decodeInput(
        map['backingStorageClassName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
