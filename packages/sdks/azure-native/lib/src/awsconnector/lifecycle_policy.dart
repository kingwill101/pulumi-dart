// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of LifecyclePolicy
class const LifecyclePolicy({
  /// The JSON repository policy text to apply to the repository. The JSON repository policy text to apply to the repository.
  final pulumi.Input<String?>? lifecyclePolicyText,

  /// The AWS account ID associated with the registry that contains the repository. If you do not specify a registry, the default registry is assumed. The AWS account ID associated with the registry that contains the repository. If you do not specify a registry, the default registry is assumed.
  final pulumi.Input<String?>? registryId,

  /// The number of days after files were last accessed in primary storage (the Standard storage class) at which to move them to Archive storage. Metadata operations such as listing the contents of a directory don't count as file access events.
  final pulumi.Input<String?>? transitionToArchive,

  /// The number of days after files were last accessed in primary storage (the Standard storage class) at which to move them to Infrequent Access (IA) storage. Metadata operations such as listing the contents of a directory don't count as file access events.
  final pulumi.Input<String?>? transitionToIA,

  /// Whether to move files back to primary (Standard) storage after they are accessed in IA or Archive storage. Metadata operations such as listing the contents of a directory don't count as file access events.
  final pulumi.Input<String?>? transitionToPrimaryStorageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lifecyclePolicyText': ?lifecyclePolicyText,
      'registryId': ?registryId,
      'transitionToArchive': ?transitionToArchive,
      'transitionToIA': ?transitionToIA,
      'transitionToPrimaryStorageClass': ?transitionToPrimaryStorageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lifecyclePolicyText: pulumi.decodeOptionalInput(
        map['lifecyclePolicyText'],
        pulumi.decodeString,
      ),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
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
