// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The action to take.
class const BucketLifecycleRuleItemActionResponse({
  /// Target storage class. Required iff the type of the action is SetStorageClass.
  required final pulumi.Input<String> storageClass,

  /// Type of the action. Currently, only Delete, SetStorageClass, and AbortIncompleteMultipartUpload are supported.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageClass': storageClass, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
