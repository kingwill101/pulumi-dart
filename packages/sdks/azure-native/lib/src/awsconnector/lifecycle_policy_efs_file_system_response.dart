// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of LifecyclePolicy
class const LifecyclePolicyEfsFileSystemResponse({
  /// The number of days after files were last accessed in primary storage (the Standard storage class) at which to move them to Archive storage. Metadata operations such as listing the contents of a directory don't count as file access events.
  final pulumi.Input<String?>? transitionToArchive,

  /// The number of days after files were last accessed in primary storage (the Standard storage class) at which to move them to Infrequent Access (IA) storage. Metadata operations such as listing the contents of a directory don't count as file access events.
  final pulumi.Input<String?>? transitionToIA,

  /// Whether to move files back to primary (Standard) storage after they are accessed in IA or Archive storage. Metadata operations such as listing the contents of a directory don't count as file access events.
  final pulumi.Input<String?>? transitionToPrimaryStorageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transitionToArchive': ?transitionToArchive,
      'transitionToIA': ?transitionToIA,
      'transitionToPrimaryStorageClass': ?transitionToPrimaryStorageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transitionToArchive: pulumi.decodeOptionalInput(
        map['transitionToArchive'],
        pulumi.decodeString,
      ),
      transitionToIA: pulumi.decodeOptionalInput(
        map['transitionToIA'],
        pulumi.decodeString,
      ),
      transitionToPrimaryStorageClass: pulumi.decodeOptionalInput(
        map['transitionToPrimaryStorageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
